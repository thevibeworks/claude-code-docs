---
title: Events
url: https://platform.claude.com/docs/en/api/ruby/beta/sessions/events
---

# Events

See the [Amazon Bedrock version](/docs/en/api/ruby/beta/bedrock/sessions/events.md) of this page.

## List Events

`beta.sessions.events.list(session_id, **kwargs) -> PageCursor<BetaManagedAgentsSessionEvent>`

**GET** `/v1/sessions/{session_id}/events`

List Events

### Parameters

- `session_id: String` (path parameter)

- `created_at_gt: optional Time` (query parameter)

  Return events created after this time (exclusive). Compared against the event's `processed_at` value.

  format: date-time

- `created_at_gte: optional Time` (query parameter)

  Return events created at or after this time (inclusive). Compared against the event's `processed_at` value.

  format: date-time

- `created_at_lt: optional Time` (query parameter)

  Return events created before this time (exclusive). Compared against the event's `processed_at` value.

  format: date-time

- `created_at_lte: optional Time` (query parameter)

  Return events created at or before this time (inclusive). Compared against the event's `processed_at` value.

  format: date-time

- `limit: optional Integer` (query parameter)

  format: int32

- `order: optional :asc | :desc` (query parameter)

  Sort direction for results, ordered by the event's `processed_at`. Defaults to `asc` (chronological).

  - `:asc`

  - `:desc`

- `page: optional String` (query parameter)

  Opaque pagination cursor from a previous response's `next_page`.

- `types: optional Array[BetaManagedAgentsSessionEventType]` (query parameter)

  Filter by event type. Values match the `type` field on returned events (for example, `user.message` or `agent.tool_use`). Omit to return all event types.

  - `:"user.message"`

  - `:"user.interrupt"`

  - `:"user.tool_confirmation"`

  - `:"user.custom_tool_result"`

  - `:"agent.custom_tool_use"`

  - `:"agent.message"`

  - `:"agent.thinking"`

  - `:"agent.mcp_tool_use"`

  - `:"agent.mcp_tool_result"`

  - `:"agent.tool_use"`

  - `:"agent.tool_result"`

  - `:"agent.thread_message_received"`

  - `:"agent.thread_message_sent"`

  - `:"agent.thread_context_compacted"`

  - `:"session.error"`

  - `:"session.status_rescheduled"`

  - `:"session.status_running"`

  - `:"session.status_idle"`

  - `:"session.status_terminated"`

  - `:"session.thread_created"`

  - `:"span.outcome_evaluation_start"`

  - `:"span.outcome_evaluation_end"`

  - `:"span.model_request_start"`

  - `:"span.model_request_end"`

  - `:"span.outcome_evaluation_ongoing"`

  - `:"user.define_outcome"`

  - `:"session.thread_status_running"`

  - `:"session.thread_status_idle"`

  - `:"session.thread_status_terminated"`

  - `:"user.tool_result"`

  - `:"session.thread_status_rescheduled"`

  - `:"session.updated"`

  - `:"system.message"`

  - `:"session.usage"`

  - `:"workflow_run.created"`

  - `:"workflow_run.status_running"`

  - `:"workflow_run.status_idle"`

  - `:"workflow_run.status_ended"`

  - `:"workflow_run.error"`

  - `:"workflow_run.phase_started"`

  - `:"workflow_run.phase_ended"`

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsSessionEvent = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 39 more`

  Union type for all event types in a session.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: :"user.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

    - `processed_at: optional Time | nil`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: :"user.interrupt"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: optional Time | nil`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: :"user.tool_confirmation"`

    - `id: String`

      Unique identifier for this event.

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: optional Time | nil`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: :"agent.custom_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the custom tool being called.

    - `processed_at: Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `:allow`

      - `:ask`

      - `:deny`

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: :always_allow`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: :always_ask`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: :auto`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: :allow`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: :ask`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: :deny`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: :"agent.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: :"agent.thinking"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: :"agent.mcp_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `mcp_server_name: String`

      Name of the MCP server providing the tool.

    - `name: String`

      Name of the MCP tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: :"agent.mcp_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `mcp_tool_use_id: String`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: :"agent.tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the agent tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: :"agent.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: :"agent.thread_message_received"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: String`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: Time`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: optional String | nil`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: :"agent.thread_message_sent"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: String`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: optional String | nil`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: :"agent.thread_context_compacted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: :"session.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | 17 more`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: :unknown_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: :retrying`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: :exhausted`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: :terminal`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: :model_overloaded_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: :model_rate_limited_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: :model_request_failed_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: :mcp_connection_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed to connect.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: :mcp_authentication_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed authentication.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: :billing_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: :credential_host_unreachable_error`

        - `credential_id: String`

          ID of the affected credential.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: String`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :tool_use_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :compaction_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: :repository_authentication_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: :repository_forbidden_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: :repository_not_found_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: :repository_checkout_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: :repository_clone_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: :media_download_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: :media_processing_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: :image_dimensions_too_large_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: :file_not_found_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: :media_rejected_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: Time`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: :"session.status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: :"session.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: :"session.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: :refusal`

      - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `:cyber`

        - `:bio`

        - `:frontier_llm`

        - `:reasoning_extraction`

        - `:general_harms`

        - `:cryptanalysis`

      - `explanation: String | nil`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: :end_turn`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: :requires_action`

        - `event_ids: Array[String]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: :retries_exhausted`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: :budget_reached`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: :refusal`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: :"session.status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: :"session.thread_created"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the callable agent the thread runs.

    - `processed_at: Time`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: String`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: String | nil`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: :"span.outcome_evaluation_start"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: :"span.outcome_evaluation_end"`

    - `id: String`

      Unique identifier for this event.

    - `explanation: String`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: String`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: String`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: Integer`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: Integer`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: Integer`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: Integer`

        Output tokens generated by this request.

        format: int32

      - `speed: optional :standard | :fast | nil`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `:standard`

        - `:fast`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: :"span.model_request_start"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: :"span.model_request_end"`

    - `id: String`

      Unique identifier for this event.

    - `is_error: bool | nil`

      Whether the model request resulted in an error.

    - `model_request_start_id: String`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: Time`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: :"span.outcome_evaluation_ongoing"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: :"user.define_outcome"`

    - `id: String`

      Unique identifier for this event.

    - `description: String`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Integer | nil`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: String`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: :"session.deleted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_running"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: :"session.updated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the update was applied.

      format: date-time

    - `agent: optional BetaManagedAgentsSessionAgent | nil`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: :agent`

      - `id: String`

      - `description: String | nil`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: :aws_role`

          - `role_arn: String`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: :service_account`

      - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: :url`

        - `name: String`

        - `url: String`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `id: BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `:"claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `:"claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `:"claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `:"claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `:"claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `:"claude-sonnet-5"`

            Efficient model for coding and agents

          - `:"claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `:"claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `:"claude-haiku-4-5"`

          - `:"claude-haiku-4-5-20251001"`

          - `:"claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `String = String`

        - `effort: optional BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | 2 more`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: :low`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: :medium`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: :high`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: :xhigh`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: :max`

        - `inference_geo: optional String`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: optional :standard | :fast`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `:standard`

          - `:fast`

      - `multiagent: BetaManagedAgentsSessionMultiagent | nil`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: :coordinator`

          - `agents: Array[BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: :agent`

              - `id: String`

              - `description: String | nil`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: :url`

                - `name: String`

                - `url: String`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: String`

              - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: :anthropic`

                  - `skill_id: String`

                  - `version: String`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: :custom`

                  - `skill_id: String`

                  - `version: String`

              - `system_: String | nil`

              - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: :agent_toolset_20260401`

                  - `configs: Array[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: :bash`

                      - `enabled: bool`

                      - `name: :bash`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: :always_allow`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: :always_ask`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: :auto`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: :edit`

                      - `enabled: bool`

                      - `name: :edit`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: :read`

                      - `enabled: bool`

                      - `name: :read`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: :write`

                      - `enabled: bool`

                      - `name: :write`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: :glob`

                      - `enabled: bool`

                      - `name: :glob`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: :grep`

                      - `enabled: bool`

                      - `name: :grep`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: :web_fetch`

                      - `enabled: bool`

                      - `name: :web_fetch`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: BetaManagedAgentsWebFetchURLSources | nil`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: :all`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: :none`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: :only`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: :except`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput | nil`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `max_content_tokens: optional Integer | nil`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: :web_search`

                      - `enabled: bool`

                      - `name: :web_search`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `user_location: optional BetaManagedAgentsUserLocation | nil`

                        Approximate user location for search result localization.

                        - `type: :approximate`

                          Location precision. Only "approximate" is supported.

                        - `city: optional String | nil`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: optional String | nil`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: optional String | nil`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: optional String | nil`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: :mcp_toolset`

                  - `configs: Array[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: String`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: String`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: :custom`

                  - `description: String`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: :object`

                    - `properties: optional Hash[Symbol, untyped] | nil`

                    - `required: optional Array[String] | nil`

                  - `name: String`

                  - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: Integer`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: :advisor`

              - `model: String`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: :multiagent_20261001`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: :enabled`

              - `model: String`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: :disabled`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: :enabled`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: :disabled`

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: :disabled`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: :disabled`

      - `name: String`

      - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system_: String | nil`

      - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: Integer`

        format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: :limit`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: String`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: optional Hash[Symbol, String]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: optional String | nil`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: :"system.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `processed_at: optional Time | nil`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: :"session.usage"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: optional Float`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: optional BetaManagedAgentsCacheCreationUsage`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: optional Integer`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: optional Integer`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: optional Integer`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: optional Integer`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: optional BetaMonetaryAmount`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: optional Integer`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: optional BetaManagedAgentsServerToolUsage`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: optional Integer`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: optional Integer`

          Number of server-executed web search requests.

          format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: :"workflow_run.created"`

    - `id: String`

      Unique identifier for this event.

    - `description: String | nil`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: String`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: Array[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: String`

        Unique identifier for the phase.

      - `description: String | nil`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: String`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: :"workflow_run.status_ended"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: :completed`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: :error`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: :timeout_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: :program_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: :unknown_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: :thread_limit_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: :max_workflow_runs_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: :stopped`

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: :"workflow_run.phase_started"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: :"workflow_run.phase_ended"`

    - `id: String`

      Unique identifier for this event.

    - `phase_started_id: String`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: :"workflow_run.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: :"workflow_run.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: :"workflow_run.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String | nil`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

page = anthropic.beta.sessions.events.list("sesn_011CZkZAtmR3yMPDzynEDxu7")

puts(page)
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

## Send Events

`beta.sessions.events.send_(session_id, **kwargs) -> BetaManagedAgentsSendSessionEvents`

**POST** `/v1/sessions/{session_id}/events`

Send Events

### Parameters

- `session_id: String` (path parameter)

- `events: Array[BetaManagedAgentsEventParams]`

  Events to send to the `session`.

  - `class BetaManagedAgentsUserMessageEventParams`

    Parameters for sending a user message to the session.

    - `type: :"user.message"`

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks for the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

  - `class BetaManagedAgentsUserInterruptEventParams`

    Parameters for sending an interrupt to pause the agent.

    - `type: :"user.interrupt"`

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEventParams`

    Parameters for confirming or denying a tool execution request.

    - `type: :"user.tool_confirmation"`

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

  - `class BetaManagedAgentsUserCustomToolResultEventParams`

    Parameters for providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsUserDefineOutcomeEventParams`

    Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

    - `type: :"user.define_outcome"`

    - `description: String`

      What the agent should produce. This is the task specification.

    - `rubric: BetaManagedAgentsFileRubricParams | BetaManagedAgentsTextRubricParams`

      How to grade the outcome. Text or file reference.

      - `class BetaManagedAgentsFileRubricParams`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubricParams`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

          maxLength: 262144

    - `max_iterations: optional Integer | nil`

      Eval→revision cycles before giving up. Default 3, max 20.

      format: int32

  - `class BetaManagedAgentsUserToolResultEventParams`

    Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      minLength: 1, maxLength: 128

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsSystemMessageEventParams`

    Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

    - `type: :"system.message"`

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks to append. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsSendSessionEvents`

  Events that were successfully sent to the session.

  - `data: optional Array[BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 4 more]`

    Sent events

    - `class BetaManagedAgentsUserMessageEvent`

      A user message event in the session conversation.

      - `type: :"user.message"`

      - `id: String`

        Unique identifier for this event.

      - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

        Array of content blocks comprising the user message.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `type: :image`

          - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

            The source of the image data.

            - `class BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `type: :base64`

              - `data: String`

                Base64-encoded image data.

                minLength: 1

              - `media_type: String`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `class BetaManagedAgentsURLImageSource`

              Image referenced by URL.

              - `type: :url`

              - `url: String`

                URL of the image to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `type: :file`

              - `file_id: String`

                ID of a previously uploaded file.

                minLength: 1

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `type: :document`

          - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

            The source of the document data.

            - `class BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `type: :base64`

              - `data: String`

                Base64-encoded document data.

                minLength: 1

              - `media_type: String`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `class BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `type: :text`

              - `data: String`

                The plain text content.

                minLength: 1

              - `media_type: :"text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `class BetaManagedAgentsURLDocumentSource`

              Document referenced by URL.

              - `type: :url`

              - `url: String`

                URL of the document to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `type: :file`

              - `file_id: String`

                ID of a previously uploaded file.

                minLength: 1

          - `context: optional String | nil`

            Additional context about the document for the model.

          - `title: optional String | nil`

            The title of the document.

        - `class BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `type: :redacted`

      - `processed_at: optional Time | nil`

        Timestamp when the agent finished processing this message.

        format: date-time

    - `class BetaManagedAgentsUserInterruptEvent`

      An interrupt event that pauses agent execution and returns control to the user.

      - `type: :"user.interrupt"`

      - `id: String`

        Unique identifier for this event.

      - `processed_at: optional Time | nil`

        Timestamp when the interrupt was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `class BetaManagedAgentsUserToolConfirmationEvent`

      A tool confirmation event that approves or denies a pending tool execution.

      - `type: :"user.tool_confirmation"`

      - `id: String`

        Unique identifier for this event.

      - `result: :allow | :deny`

        The confirmation result: 'allow' or 'deny'.

        - `:allow`

        - `:deny`

      - `tool_use_id: String`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `deny_message: optional String | nil`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

      - `processed_at: optional Time | nil`

        Timestamp when the confirmation was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserCustomToolResultEvent`

      Event sent by the client providing the result of a custom tool execution.

      - `type: :"user.custom_tool_result"`

      - `id: String`

        Unique identifier for this event.

      - `custom_tool_use_id: String`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `type: :search_result`

          - `citations: BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `enabled: bool`

              Whether citations are enabled for this search result.

          - `content: Array[BetaManagedAgentsSearchResultContent]`

            Array of text content blocks from the search result.

            - `type: :text`

            - `text: String`

              The text content.

              minLength: 1

          - `source: String`

            The URL source of the search result.

            minLength: 1

          - `title: String`

            The title of the search result.

            minLength: 1

      - `is_error: optional bool | nil`

        Whether the tool execution resulted in an error.

      - `processed_at: optional Time | nil`

        Timestamp when this result was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserDefineOutcomeEvent`

      Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

      - `type: :"user.define_outcome"`

      - `id: String`

        Unique identifier for this event.

      - `description: String`

        What the agent should produce. Copied from the input event.

      - `max_iterations: Integer | nil`

        Evaluate-then-revise cycles before giving up. Default 3, max 20.

        format: int32

      - `outcome_id: String`

        Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

      - `processed_at: Time`

        Timestamp when the outcome was accepted.

        format: date-time

      - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

        How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

        - `class BetaManagedAgentsFileRubric`

          Rubric referenced by a file uploaded via the Files API.

          - `type: :file`

          - `file_id: String`

            ID of the rubric file.

        - `class BetaManagedAgentsTextRubric`

          Rubric content provided inline as text.

          - `type: :text`

          - `content: String`

            Rubric content. Plain text or markdown — the grader treats it as freeform text.

    - `class BetaManagedAgentsUserToolResultEvent`

      Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `type: :"user.tool_result"`

      - `id: String`

        Unique identifier for this event.

      - `tool_use_id: String`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `is_error: optional bool | nil`

        Whether the tool execution resulted in an error.

      - `processed_at: optional Time | nil`

        Timestamp when this result was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsSystemMessageEvent`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `type: :"system.message"`

      - `id: String`

        Unique identifier for this event.

      - `content: Array[BetaManagedAgentsSystemContentBlock]`

        System content blocks. Text-only.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `processed_at: optional Time | nil`

        Timestamp when this system message was processed.

        format: date-time

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_managed_agents_send_session_events = anthropic.beta.sessions.events.send_(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  events: [{content: [{text: "Where is my order #1234?", type: :text}], type: :"user.message"}]
)

puts(beta_managed_agents_send_session_events)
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

## Stream Events

`beta.sessions.events.stream_events(session_id, **kwargs) -> Stream<BetaManagedAgentsStreamSessionEvents>`

**GET** `/v1/sessions/{session_id}/events/stream`

Stream Events

### Parameters

- `session_id: String` (path parameter)

- `event_deltas: optional Array[BetaManagedAgentsDeltaType]` (query parameter)

  When set, this connection also receives streaming deltas (`event_start`, `event_delta`) while an event is being produced, before the event itself arrives. Deltas are best-effort; when the final event is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no final event — its terminal `span.model_request_end` closes the preview. Accepts one or more event types to preview and may be repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is start-only — a signal that the agent has begun extended thinking, concluded by the `agent.thinking` event itself. Only previews of the requested event types are sent.

  - `:"agent.message"`

  - `:"agent.thinking"`

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsStreamSessionEvents = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 41 more`

  Server-sent event in the session stream.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: :"user.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

    - `processed_at: optional Time | nil`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: :"user.interrupt"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: optional Time | nil`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: :"user.tool_confirmation"`

    - `id: String`

      Unique identifier for this event.

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: optional Time | nil`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: :"agent.custom_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the custom tool being called.

    - `processed_at: Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `:allow`

      - `:ask`

      - `:deny`

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: :always_allow`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: :always_ask`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: :auto`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: :allow`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: :ask`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: :deny`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: :"agent.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: :"agent.thinking"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: :"agent.mcp_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `mcp_server_name: String`

      Name of the MCP server providing the tool.

    - `name: String`

      Name of the MCP tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: :"agent.mcp_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `mcp_tool_use_id: String`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: :"agent.tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the agent tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: :"agent.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: :"agent.thread_message_received"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: String`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: Time`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: optional String | nil`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: :"agent.thread_message_sent"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: String`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: optional String | nil`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: :"agent.thread_context_compacted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: :"session.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | 17 more`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: :unknown_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: :retrying`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: :exhausted`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: :terminal`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: :model_overloaded_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: :model_rate_limited_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: :model_request_failed_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: :mcp_connection_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed to connect.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: :mcp_authentication_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed authentication.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: :billing_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: :credential_host_unreachable_error`

        - `credential_id: String`

          ID of the affected credential.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: String`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :tool_use_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :compaction_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: :repository_authentication_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: :repository_forbidden_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: :repository_not_found_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: :repository_checkout_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: :repository_clone_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: :media_download_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: :media_processing_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: :image_dimensions_too_large_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: :file_not_found_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: :media_rejected_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: Time`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: :"session.status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: :"session.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: :"session.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: :refusal`

      - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `:cyber`

        - `:bio`

        - `:frontier_llm`

        - `:reasoning_extraction`

        - `:general_harms`

        - `:cryptanalysis`

      - `explanation: String | nil`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: :end_turn`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: :requires_action`

        - `event_ids: Array[String]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: :retries_exhausted`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: :budget_reached`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: :refusal`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: :"session.status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: :"session.thread_created"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the callable agent the thread runs.

    - `processed_at: Time`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: String`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: String | nil`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: :"span.outcome_evaluation_start"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: :"span.outcome_evaluation_end"`

    - `id: String`

      Unique identifier for this event.

    - `explanation: String`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: String`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: String`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: Integer`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: Integer`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: Integer`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: Integer`

        Output tokens generated by this request.

        format: int32

      - `speed: optional :standard | :fast | nil`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `:standard`

        - `:fast`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: :"span.model_request_start"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: :"span.model_request_end"`

    - `id: String`

      Unique identifier for this event.

    - `is_error: bool | nil`

      Whether the model request resulted in an error.

    - `model_request_start_id: String`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: Time`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: :"span.outcome_evaluation_ongoing"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: :"user.define_outcome"`

    - `id: String`

      Unique identifier for this event.

    - `description: String`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Integer | nil`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: String`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: :"session.deleted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_running"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: :"session.updated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the update was applied.

      format: date-time

    - `agent: optional BetaManagedAgentsSessionAgent | nil`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: :agent`

      - `id: String`

      - `description: String | nil`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: :aws_role`

          - `role_arn: String`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: :service_account`

      - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: :url`

        - `name: String`

        - `url: String`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `id: BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `:"claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `:"claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `:"claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `:"claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `:"claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `:"claude-sonnet-5"`

            Efficient model for coding and agents

          - `:"claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `:"claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `:"claude-haiku-4-5"`

          - `:"claude-haiku-4-5-20251001"`

          - `:"claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `String = String`

        - `effort: optional BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | 2 more`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: :low`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: :medium`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: :high`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: :xhigh`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: :max`

        - `inference_geo: optional String`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: optional :standard | :fast`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `:standard`

          - `:fast`

      - `multiagent: BetaManagedAgentsSessionMultiagent | nil`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: :coordinator`

          - `agents: Array[BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: :agent`

              - `id: String`

              - `description: String | nil`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: :url`

                - `name: String`

                - `url: String`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: String`

              - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: :anthropic`

                  - `skill_id: String`

                  - `version: String`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: :custom`

                  - `skill_id: String`

                  - `version: String`

              - `system_: String | nil`

              - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: :agent_toolset_20260401`

                  - `configs: Array[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: :bash`

                      - `enabled: bool`

                      - `name: :bash`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: :always_allow`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: :always_ask`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: :auto`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: :edit`

                      - `enabled: bool`

                      - `name: :edit`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: :read`

                      - `enabled: bool`

                      - `name: :read`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: :write`

                      - `enabled: bool`

                      - `name: :write`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: :glob`

                      - `enabled: bool`

                      - `name: :glob`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: :grep`

                      - `enabled: bool`

                      - `name: :grep`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: :web_fetch`

                      - `enabled: bool`

                      - `name: :web_fetch`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: BetaManagedAgentsWebFetchURLSources | nil`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: :all`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: :none`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: :only`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: :except`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput | nil`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `max_content_tokens: optional Integer | nil`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: :web_search`

                      - `enabled: bool`

                      - `name: :web_search`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `user_location: optional BetaManagedAgentsUserLocation | nil`

                        Approximate user location for search result localization.

                        - `type: :approximate`

                          Location precision. Only "approximate" is supported.

                        - `city: optional String | nil`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: optional String | nil`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: optional String | nil`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: optional String | nil`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: :mcp_toolset`

                  - `configs: Array[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: String`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: String`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: :custom`

                  - `description: String`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: :object`

                    - `properties: optional Hash[Symbol, untyped] | nil`

                    - `required: optional Array[String] | nil`

                  - `name: String`

                  - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: Integer`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: :advisor`

              - `model: String`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: :multiagent_20261001`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: :enabled`

              - `model: String`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: :disabled`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: :enabled`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: :disabled`

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: :disabled`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: :disabled`

      - `name: String`

      - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system_: String | nil`

      - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: Integer`

        format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: :limit`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: String`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: optional Hash[Symbol, String]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: optional String | nil`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: :event_start`

    - `event: BetaManagedAgentsStartEventPreview`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `class BetaManagedAgentsAgentMessagePreview`

        - `type: :"agent.message"`

        - `id: String`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `class BetaManagedAgentsAgentThinkingPreview`

        - `type: :"agent.thinking"`

        - `id: String`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `class BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: :event_delta`

    - `delta: BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `type: :content_delta`

      - `content: BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `index: optional Integer`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `event_id: String`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: :"system.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `processed_at: optional Time | nil`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: :"session.usage"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: optional Float`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: optional BetaManagedAgentsCacheCreationUsage`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: optional Integer`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: optional Integer`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: optional Integer`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: optional Integer`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: optional BetaMonetaryAmount`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: optional Integer`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: optional BetaManagedAgentsServerToolUsage`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: optional Integer`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: optional Integer`

          Number of server-executed web search requests.

          format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: :"workflow_run.created"`

    - `id: String`

      Unique identifier for this event.

    - `description: String | nil`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: String`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: Array[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: String`

        Unique identifier for the phase.

      - `description: String | nil`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: String`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: :"workflow_run.status_ended"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: :completed`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: :error`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: :timeout_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: :program_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: :unknown_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: :thread_limit_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: :max_workflow_runs_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: :stopped`

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: :"workflow_run.phase_started"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: :"workflow_run.phase_ended"`

    - `id: String`

      Unique identifier for this event.

    - `phase_started_id: String`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: :"workflow_run.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: :"workflow_run.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: :"workflow_run.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String | nil`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

stream = anthropic.beta.sessions.events.stream_events("sesn_011CZkZAtmR3yMPDzynEDxu7")

stream.each do |event|
  puts(event)
end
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

## Domain types

### Beta Managed Agents Agent Auto Evaluated Permission

- `type BetaManagedAgentsAgentAutoEvaluatedPermission = BetaManagedAgentsAgentAutoEvaluatedPermissionAllow | BetaManagedAgentsAgentAutoEvaluatedPermissionAsk | BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

  The server's per-invocation judgement under the auto permission policy. Its type always equals the event's top-level evaluated_permission. Open union: clients must tolerate unknown variants.

  - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

    The server judged the invocation safe to execute without client approval.

    - `type: :allow`

  - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

    The server reached no judgement; the invocation is held for client approval.

    - `type: :ask`

    - `reason_code: String`

      The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

      maxLength: 64

  - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

    The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

    - `type: :deny`

    - `reason_code: String`

      The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

      maxLength: 64

### Beta Managed Agents Agent Auto Evaluated Permission Allow

- `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

  The server judged the invocation safe to execute without client approval.

  - `type: :allow`

### Beta Managed Agents Agent Auto Evaluated Permission Ask

- `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

  The server reached no judgement; the invocation is held for client approval.

  - `type: :ask`

  - `reason_code: String`

    The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

    maxLength: 64

### Beta Managed Agents Agent Auto Evaluated Permission Deny

- `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

  The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

  - `type: :deny`

  - `reason_code: String`

    The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

    maxLength: 64

### Beta Managed Agents Agent Custom Tool Use Event

- `class BetaManagedAgentsAgentCustomToolUseEvent`

  Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

  - `type: :"agent.custom_tool_use"`

  - `id: String`

    Unique identifier for this event.

  - `input: Hash[Symbol, untyped]`

    Input parameters for the tool call.

  - `name: String`

    Name of the custom tool being called.

  - `processed_at: Time`

    Timestamp when this tool use was processed.

    format: date-time

  - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

    The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

    - `:allow`

    - `:ask`

    - `:deny`

  - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `type: :always_allow`

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `type: :always_ask`

    - `class BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `type: :auto`

      - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

        The server's judgement for this invocation.

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `type: :allow`

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `type: :ask`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `type: :deny`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `session_thread_id: optional String | nil`

    When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

### Beta Managed Agents Agent Evaluated Permission

- `type BetaManagedAgentsAgentEvaluatedPermission = :allow | :ask | :deny`

  - `:allow`

  - `:ask`

  - `:deny`

### Beta Managed Agents Agent MCP Tool Result Event

- `class BetaManagedAgentsAgentMCPToolResultEvent`

  Event representing the result of an MCP tool execution.

  - `type: :"agent.mcp_tool_result"`

  - `id: String`

    Unique identifier for this event.

  - `mcp_tool_use_id: String`

    The id of the `agent.mcp_tool_use` event this result corresponds to.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

    The result content returned by the tool.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `type: :search_result`

      - `citations: BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `enabled: bool`

          Whether citations are enabled for this search result.

      - `content: Array[BetaManagedAgentsSearchResultContent]`

        Array of text content blocks from the search result.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `source: String`

        The URL source of the search result.

        minLength: 1

      - `title: String`

        The title of the search result.

        minLength: 1

  - `is_error: optional bool | nil`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Agent MCP Tool Use Event

- `class BetaManagedAgentsAgentMCPToolUseEvent`

  Event emitted when the agent invokes a tool provided by an MCP server.

  - `type: :"agent.mcp_tool_use"`

  - `id: String`

    Unique identifier for this event.

  - `input: Hash[Symbol, untyped]`

    Input parameters for the tool call.

  - `mcp_server_name: String`

    Name of the MCP server providing the tool.

  - `name: String`

    Name of the MCP tool being used.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

    The evaluated permission policy for this tool invocation.

    - `:allow`

    - `:ask`

    - `:deny`

  - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `type: :always_allow`

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `type: :always_ask`

    - `class BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `type: :auto`

      - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

        The server's judgement for this invocation.

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `type: :allow`

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `type: :ask`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `type: :deny`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `session_thread_id: optional String | nil`

    When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

### Beta Managed Agents Agent Message Event

- `class BetaManagedAgentsAgentMessageEvent`

  An agent response event in the session conversation.

  - `type: :"agent.message"`

  - `id: String`

    Unique identifier for this event.

  - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock]`

    Array of text blocks comprising the agent response.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `type: :redacted`

  - `processed_at: Time`

    Timestamp when this response was generated.

    format: date-time

### Beta Managed Agents Agent Thinking Event

- `class BetaManagedAgentsAgentThinkingEvent`

  Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

  - `type: :"agent.thinking"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this thinking was produced.

    format: date-time

### Beta Managed Agents Agent Thread Context Compacted Event

- `class BetaManagedAgentsAgentThreadContextCompactedEvent`

  Indicates that context compaction (summarization) occurred during the session.

  - `type: :"agent.thread_context_compacted"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when compaction was processed.

    format: date-time

### Beta Managed Agents Agent Thread Message Received Event

- `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

  Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

  - `type: :"agent.thread_message_received"`

  - `id: String`

    Unique identifier for this event.

  - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

    Message content blocks.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `type: :redacted`

  - `from_session_thread_id: String`

    Public `sthr_` ID of the thread that sent the message.

  - `processed_at: Time`

    Timestamp when the message was received.

    format: date-time

  - `from_agent_name: optional String | nil`

    Name of the callable agent this message came from. Absent when received from the primary agent.

### Beta Managed Agents Agent Thread Message Sent Event

- `class BetaManagedAgentsAgentThreadMessageSentEvent`

  Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

  - `type: :"agent.thread_message_sent"`

  - `id: String`

    Unique identifier for this event.

  - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

    Message content blocks.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `type: :redacted`

  - `processed_at: Time`

    Timestamp when the message was sent.

    format: date-time

  - `to_session_thread_id: String`

    Public `sthr_` ID of the thread the message was sent to.

  - `to_agent_name: optional String | nil`

    Name of the callable agent this message was sent to. Absent when sent to the primary agent.

### Beta Managed Agents Agent Tool Evaluation

- `type BetaManagedAgentsAgentToolEvaluation = BetaManagedAgentsAgentToolEvaluationAlwaysAllow | BetaManagedAgentsAgentToolEvaluationAlwaysAsk | BetaManagedAgentsAgentToolEvaluationAuto`

  Names the resolved permission_policy that produced evaluated_permission, and under auto carries the judgement. Open union: clients must tolerate unknown variants.

  - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

    The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

    - `type: :always_allow`

  - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

    The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

    - `type: :always_ask`

  - `class BetaManagedAgentsAgentToolEvaluationAuto`

    The resolved permission_policy was auto: the server judged this invocation individually.

    - `type: :auto`

    - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

      The server's judgement for this invocation.

      - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

        The server judged the invocation safe to execute without client approval.

        - `type: :allow`

      - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

        The server reached no judgement; the invocation is held for client approval.

        - `type: :ask`

        - `reason_code: String`

          The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

          maxLength: 64

      - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

        The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

        - `type: :deny`

        - `reason_code: String`

          The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

          maxLength: 64

### Beta Managed Agents Agent Tool Evaluation Always Allow

- `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

  The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

  - `type: :always_allow`

### Beta Managed Agents Agent Tool Evaluation Always Ask

- `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

  The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

  - `type: :always_ask`

### Beta Managed Agents Agent Tool Evaluation Auto

- `class BetaManagedAgentsAgentToolEvaluationAuto`

  The resolved permission_policy was auto: the server judged this invocation individually.

  - `type: :auto`

  - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

    The server's judgement for this invocation.

    - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

      The server judged the invocation safe to execute without client approval.

      - `type: :allow`

    - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

      The server reached no judgement; the invocation is held for client approval.

      - `type: :ask`

      - `reason_code: String`

        The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

        maxLength: 64

    - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

      The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

      - `type: :deny`

      - `reason_code: String`

        The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

        maxLength: 64

### Beta Managed Agents Agent Tool Result Event

- `class BetaManagedAgentsAgentToolResultEvent`

  Event representing the result of an agent tool execution.

  - `type: :"agent.tool_result"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `tool_use_id: String`

    The id of the `agent.tool_use` event this result corresponds to.

  - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

    The result content returned by the tool.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `type: :search_result`

      - `citations: BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `enabled: bool`

          Whether citations are enabled for this search result.

      - `content: Array[BetaManagedAgentsSearchResultContent]`

        Array of text content blocks from the search result.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `source: String`

        The URL source of the search result.

        minLength: 1

      - `title: String`

        The title of the search result.

        minLength: 1

  - `is_error: optional bool | nil`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Agent Tool Use Event

- `class BetaManagedAgentsAgentToolUseEvent`

  Event emitted when the agent invokes a built-in agent tool.

  - `type: :"agent.tool_use"`

  - `id: String`

    Unique identifier for this event.

  - `input: Hash[Symbol, untyped]`

    Input parameters for the tool call.

  - `name: String`

    Name of the agent tool being used.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

    The evaluated permission policy for this tool invocation.

    - `:allow`

    - `:ask`

    - `:deny`

  - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `type: :always_allow`

    - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `type: :always_ask`

    - `class BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `type: :auto`

      - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

        The server's judgement for this invocation.

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `type: :allow`

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `type: :ask`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `type: :deny`

          - `reason_code: String`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `session_thread_id: optional String | nil`

    When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

### Beta Managed Agents Base64 Document Source

- `class BetaManagedAgentsBase64DocumentSource`

  Base64-encoded document data.

  - `type: :base64`

  - `data: String`

    Base64-encoded document data.

    minLength: 1

  - `media_type: String`

    MIME type of the document (e.g., "application/pdf").

    minLength: 1

### Beta Managed Agents Base64 Image Source

- `class BetaManagedAgentsBase64ImageSource`

  Base64-encoded image data.

  - `type: :base64`

  - `data: String`

    Base64-encoded image data.

    minLength: 1

  - `media_type: String`

    MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

    minLength: 1

### Beta Managed Agents Billing Error Object

- `class BetaManagedAgentsBillingErrorObject`

  The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

  - `type: :billing_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Compaction Limit Reached Error Object

- `class BetaManagedAgentsCompactionLimitReachedErrorObject`

  The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

  - `type: :compaction_limit_reached_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Credential Host Unreachable Error Object

- `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

  An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

  - `type: :credential_host_unreachable_error`

  - `credential_id: String`

    ID of the affected credential.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

  - `vault_id: String`

    ID of the vault containing the affected credential.

### Beta Managed Agents Document Block

- `class BetaManagedAgentsDocumentBlock`

  Document content, either specified directly as base64 data, as text, or as a reference via a URL.

  - `type: :document`

  - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

    The source of the document data.

    - `class BetaManagedAgentsBase64DocumentSource`

      Base64-encoded document data.

      - `type: :base64`

      - `data: String`

        Base64-encoded document data.

        minLength: 1

      - `media_type: String`

        MIME type of the document (e.g., "application/pdf").

        minLength: 1

    - `class BetaManagedAgentsPlainTextDocumentSource`

      Plain text document content.

      - `type: :text`

      - `data: String`

        The plain text content.

        minLength: 1

      - `media_type: :"text/plain"`

        MIME type of the text content. Must be "text/plain".

    - `class BetaManagedAgentsURLDocumentSource`

      Document referenced by URL.

      - `type: :url`

      - `url: String`

        URL of the document to fetch.

        minLength: 1

    - `class BetaManagedAgentsFileDocumentSource`

      Document referenced by file ID.

      - `type: :file`

      - `file_id: String`

        ID of a previously uploaded file.

        minLength: 1

  - `context: optional String | nil`

    Additional context about the document for the model.

  - `title: optional String | nil`

    The title of the document.

### Beta Managed Agents Event Params

- `type BetaManagedAgentsEventParams = BetaManagedAgentsUserMessageEventParams | BetaManagedAgentsUserInterruptEventParams | BetaManagedAgentsUserToolConfirmationEventParams | 4 more`

  Union type for event parameters that can be sent to a session.

  - `class BetaManagedAgentsUserMessageEventParams`

    Parameters for sending a user message to the session.

    - `type: :"user.message"`

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks for the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

  - `class BetaManagedAgentsUserInterruptEventParams`

    Parameters for sending an interrupt to pause the agent.

    - `type: :"user.interrupt"`

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEventParams`

    Parameters for confirming or denying a tool execution request.

    - `type: :"user.tool_confirmation"`

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

  - `class BetaManagedAgentsUserCustomToolResultEventParams`

    Parameters for providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsUserDefineOutcomeEventParams`

    Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

    - `type: :"user.define_outcome"`

    - `description: String`

      What the agent should produce. This is the task specification.

    - `rubric: BetaManagedAgentsFileRubricParams | BetaManagedAgentsTextRubricParams`

      How to grade the outcome. Text or file reference.

      - `class BetaManagedAgentsFileRubricParams`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubricParams`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

          maxLength: 262144

    - `max_iterations: optional Integer | nil`

      Eval→revision cycles before giving up. Default 3, max 20.

      format: int32

  - `class BetaManagedAgentsUserToolResultEventParams`

    Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      minLength: 1, maxLength: 128

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsSystemMessageEventParams`

    Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

    - `type: :"system.message"`

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks to append. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

### Beta Managed Agents File Document Source

- `class BetaManagedAgentsFileDocumentSource`

  Document referenced by file ID.

  - `type: :file`

  - `file_id: String`

    ID of a previously uploaded file.

    minLength: 1

### Beta Managed Agents File Image Source

- `class BetaManagedAgentsFileImageSource`

  Image referenced by file ID.

  - `type: :file`

  - `file_id: String`

    ID of a previously uploaded file.

    minLength: 1

### Beta Managed Agents File Not Found Error Object

- `class BetaManagedAgentsFileNotFoundErrorObject`

  The agent went on without an image or document, because its File no longer exists or the session cannot access it.

  - `type: :file_not_found_error`

  - `content_index: Integer | nil`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `event_id: String | nil`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents File Rubric

- `class BetaManagedAgentsFileRubric`

  Rubric referenced by a file uploaded via the Files API.

  - `type: :file`

  - `file_id: String`

    ID of the rubric file.

### Beta Managed Agents File Rubric Params

- `class BetaManagedAgentsFileRubricParams`

  Rubric referenced by a file uploaded via the Files API.

  - `type: :file`

  - `file_id: String`

    ID of the rubric file.

### Beta Managed Agents Image Block

- `class BetaManagedAgentsImageBlock`

  Image content specified directly as base64 data or as a reference via a URL.

  - `type: :image`

  - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

    The source of the image data.

    - `class BetaManagedAgentsBase64ImageSource`

      Base64-encoded image data.

      - `type: :base64`

      - `data: String`

        Base64-encoded image data.

        minLength: 1

      - `media_type: String`

        MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

        minLength: 1

    - `class BetaManagedAgentsURLImageSource`

      Image referenced by URL.

      - `type: :url`

      - `url: String`

        URL of the image to fetch.

        minLength: 1

    - `class BetaManagedAgentsFileImageSource`

      Image referenced by file ID.

      - `type: :file`

      - `file_id: String`

        ID of a previously uploaded file.

        minLength: 1

### Beta Managed Agents Image Dimensions Too Large Error Object

- `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

  The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

  - `type: :image_dimensions_too_large_error`

  - `content_index: Integer | nil`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `event_id: String | nil`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Max Workflow Runs Workflow Run Error Object

- `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

  No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

  - `type: :max_workflow_runs_error`

  - `message: String`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents MCP Authentication Failed Error Object

- `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

  Authentication to an MCP server failed.

  - `type: :mcp_authentication_failed_error`

  - `mcp_server_name: String`

    Name of the MCP server that failed authentication.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents MCP Connection Failed Error Object

- `class BetaManagedAgentsMCPConnectionFailedErrorObject`

  Failed to connect to an MCP server.

  - `type: :mcp_connection_failed_error`

  - `mcp_server_name: String`

    Name of the MCP server that failed to connect.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Media Download Failed Error Object

- `class BetaManagedAgentsMediaDownloadFailedErrorObject`

  The agent went on without an image or document, because its URL could not be downloaded.

  - `type: :media_download_failed_error`

  - `content_index: Integer | nil`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `event_id: String | nil`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Media Processing Failed Error Object

- `class BetaManagedAgentsMediaProcessingFailedErrorObject`

  The agent went on without an image or document, because its content could not be read.

  - `type: :media_processing_failed_error`

  - `content_index: Integer | nil`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `event_id: String | nil`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Media Rejected Error Object

- `class BetaManagedAgentsMediaRejectedErrorObject`

  The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

  - `type: :media_rejected_error`

  - `content_index: Integer | nil`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `event_id: String | nil`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Model Overloaded Error Object

- `class BetaManagedAgentsModelOverloadedErrorObject`

  The model is currently overloaded. Emitted after automatic retries are exhausted.

  - `type: :model_overloaded_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Model Rate Limited Error Object

- `class BetaManagedAgentsModelRateLimitedErrorObject`

  The model request was rate-limited.

  - `type: :model_rate_limited_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Model Request Failed Error Object

- `class BetaManagedAgentsModelRequestFailedErrorObject`

  A model request failed for a reason other than overload or rate-limiting.

  - `type: :model_request_failed_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Plain Text Document Source

- `class BetaManagedAgentsPlainTextDocumentSource`

  Plain text document content.

  - `type: :text`

  - `data: String`

    The plain text content.

    minLength: 1

  - `media_type: :"text/plain"`

    MIME type of the text content. Must be "text/plain".

### Beta Managed Agents Program Workflow Run Error Object

- `class BetaManagedAgentsProgramWorkflowRunErrorObject`

  The plan, a program that the agent wrote, failed, or the server refused it.

  - `type: :program_error`

  - `message: String`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Redacted Block

- `class BetaManagedAgentsRedactedBlock`

  Placeholder for content withheld by Anthropic model policy.

  - `type: :redacted`

### Beta Managed Agents Repository Authentication Error Object

- `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

  The repository host rejected the credentials, or required credentials and received none.

  - `type: :repository_authentication_error`

  - `message: String`

    Human-readable error description.

  - `repository_url: String | nil`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Repository Checkout Error Object

- `class BetaManagedAgentsRepositoryCheckoutErrorObject`

  The requested branch or commit does not exist in the repository.

  - `type: :repository_checkout_error`

  - `message: String`

    Human-readable error description.

  - `repository_url: String | nil`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Repository Clone Error Object

- `class BetaManagedAgentsRepositoryCloneErrorObject`

  The repository could not be cloned.

  - `type: :repository_clone_error`

  - `message: String`

    Human-readable error description.

  - `repository_url: String | nil`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Repository Forbidden Error Object

- `class BetaManagedAgentsRepositoryForbiddenErrorObject`

  The repository host refused access to the repository.

  - `type: :repository_forbidden_error`

  - `message: String`

    Human-readable error description.

  - `repository_url: String | nil`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Repository Not Found Error Object

- `class BetaManagedAgentsRepositoryNotFoundErrorObject`

  The repository host reported the repository as not found.

  - `type: :repository_not_found_error`

  - `message: String`

    Human-readable error description.

  - `repository_url: String | nil`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Retry Status Exhausted

- `class BetaManagedAgentsRetryStatusExhausted`

  This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

  - `type: :exhausted`

### Beta Managed Agents Retry Status Retrying

- `class BetaManagedAgentsRetryStatusRetrying`

  The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

  - `type: :retrying`

### Beta Managed Agents Retry Status Terminal

- `class BetaManagedAgentsRetryStatusTerminal`

  The session encountered a terminal error and will transition to `terminated` state.

  - `type: :terminal`

### Beta Managed Agents Search Result Block

- `class BetaManagedAgentsSearchResultBlock`

  A block containing a web search result.

  - `type: :search_result`

  - `citations: BetaManagedAgentsSearchResultCitations`

    Citation settings for this search result.

    - `enabled: bool`

      Whether citations are enabled for this search result.

  - `content: Array[BetaManagedAgentsSearchResultContent]`

    Array of text content blocks from the search result.

    - `type: :text`

    - `text: String`

      The text content.

      minLength: 1

  - `source: String`

    The URL source of the search result.

    minLength: 1

  - `title: String`

    The title of the search result.

    minLength: 1

### Beta Managed Agents Search Result Citations

- `class BetaManagedAgentsSearchResultCitations`

  Citation settings for a search result.

  - `enabled: bool`

    Whether citations are enabled for this search result.

### Beta Managed Agents Search Result Content

- `class BetaManagedAgentsSearchResultContent`

  Text content within a search result.

  - `type: :text`

  - `text: String`

    The text content.

    minLength: 1

### Beta Managed Agents Send Session Events

- `class BetaManagedAgentsSendSessionEvents`

  Events that were successfully sent to the session.

  - `data: optional Array[BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 4 more]`

    Sent events

    - `class BetaManagedAgentsUserMessageEvent`

      A user message event in the session conversation.

      - `type: :"user.message"`

      - `id: String`

        Unique identifier for this event.

      - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

        Array of content blocks comprising the user message.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `type: :image`

          - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

            The source of the image data.

            - `class BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `type: :base64`

              - `data: String`

                Base64-encoded image data.

                minLength: 1

              - `media_type: String`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `class BetaManagedAgentsURLImageSource`

              Image referenced by URL.

              - `type: :url`

              - `url: String`

                URL of the image to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `type: :file`

              - `file_id: String`

                ID of a previously uploaded file.

                minLength: 1

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `type: :document`

          - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

            The source of the document data.

            - `class BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `type: :base64`

              - `data: String`

                Base64-encoded document data.

                minLength: 1

              - `media_type: String`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `class BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `type: :text`

              - `data: String`

                The plain text content.

                minLength: 1

              - `media_type: :"text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `class BetaManagedAgentsURLDocumentSource`

              Document referenced by URL.

              - `type: :url`

              - `url: String`

                URL of the document to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `type: :file`

              - `file_id: String`

                ID of a previously uploaded file.

                minLength: 1

          - `context: optional String | nil`

            Additional context about the document for the model.

          - `title: optional String | nil`

            The title of the document.

        - `class BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `type: :redacted`

      - `processed_at: optional Time | nil`

        Timestamp when the agent finished processing this message.

        format: date-time

    - `class BetaManagedAgentsUserInterruptEvent`

      An interrupt event that pauses agent execution and returns control to the user.

      - `type: :"user.interrupt"`

      - `id: String`

        Unique identifier for this event.

      - `processed_at: optional Time | nil`

        Timestamp when the interrupt was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `class BetaManagedAgentsUserToolConfirmationEvent`

      A tool confirmation event that approves or denies a pending tool execution.

      - `type: :"user.tool_confirmation"`

      - `id: String`

        Unique identifier for this event.

      - `result: :allow | :deny`

        The confirmation result: 'allow' or 'deny'.

        - `:allow`

        - `:deny`

      - `tool_use_id: String`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `deny_message: optional String | nil`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

      - `processed_at: optional Time | nil`

        Timestamp when the confirmation was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserCustomToolResultEvent`

      Event sent by the client providing the result of a custom tool execution.

      - `type: :"user.custom_tool_result"`

      - `id: String`

        Unique identifier for this event.

      - `custom_tool_use_id: String`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `type: :search_result`

          - `citations: BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `enabled: bool`

              Whether citations are enabled for this search result.

          - `content: Array[BetaManagedAgentsSearchResultContent]`

            Array of text content blocks from the search result.

            - `type: :text`

            - `text: String`

              The text content.

              minLength: 1

          - `source: String`

            The URL source of the search result.

            minLength: 1

          - `title: String`

            The title of the search result.

            minLength: 1

      - `is_error: optional bool | nil`

        Whether the tool execution resulted in an error.

      - `processed_at: optional Time | nil`

        Timestamp when this result was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserDefineOutcomeEvent`

      Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

      - `type: :"user.define_outcome"`

      - `id: String`

        Unique identifier for this event.

      - `description: String`

        What the agent should produce. Copied from the input event.

      - `max_iterations: Integer | nil`

        Evaluate-then-revise cycles before giving up. Default 3, max 20.

        format: int32

      - `outcome_id: String`

        Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

      - `processed_at: Time`

        Timestamp when the outcome was accepted.

        format: date-time

      - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

        How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

        - `class BetaManagedAgentsFileRubric`

          Rubric referenced by a file uploaded via the Files API.

          - `type: :file`

          - `file_id: String`

            ID of the rubric file.

        - `class BetaManagedAgentsTextRubric`

          Rubric content provided inline as text.

          - `type: :text`

          - `content: String`

            Rubric content. Plain text or markdown — the grader treats it as freeform text.

    - `class BetaManagedAgentsUserToolResultEvent`

      Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `type: :"user.tool_result"`

      - `id: String`

        Unique identifier for this event.

      - `tool_use_id: String`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `is_error: optional bool | nil`

        Whether the tool execution resulted in an error.

      - `processed_at: optional Time | nil`

        Timestamp when this result was processed.

        format: date-time

      - `session_thread_id: optional String | nil`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsSystemMessageEvent`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `type: :"system.message"`

      - `id: String`

        Unique identifier for this event.

      - `content: Array[BetaManagedAgentsSystemContentBlock]`

        System content blocks. Text-only.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `processed_at: optional Time | nil`

        Timestamp when this system message was processed.

        format: date-time

### Beta Managed Agents Session Budget Reached

- `class BetaManagedAgentsSessionBudgetReached`

  The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

  - `type: :budget_reached`

### Beta Managed Agents Session Deleted Event

- `class BetaManagedAgentsSessionDeletedEvent`

  Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

  - `type: :"session.deleted"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when the session was deleted.

    format: date-time

### Beta Managed Agents Session End Turn

- `class BetaManagedAgentsSessionEndTurn`

  The agent completed its turn naturally and is ready for the next user message.

  - `type: :end_turn`

### Beta Managed Agents Session Error Event

- `class BetaManagedAgentsSessionErrorEvent`

  An error event indicating a problem occurred during session execution.

  - `type: :"session.error"`

  - `id: String`

    Unique identifier for this event.

  - `error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | 17 more`

    - `class BetaManagedAgentsUnknownErrorObject`

      An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

      - `type: :unknown_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type: :retrying`

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type: :exhausted`

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

          - `type: :terminal`

    - `class BetaManagedAgentsModelOverloadedErrorObject`

      The model is currently overloaded. Emitted after automatic retries are exhausted.

      - `type: :model_overloaded_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsModelRateLimitedErrorObject`

      The model request was rate-limited.

      - `type: :model_rate_limited_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsModelRequestFailedErrorObject`

      A model request failed for a reason other than overload or rate-limiting.

      - `type: :model_request_failed_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

      Failed to connect to an MCP server.

      - `type: :mcp_connection_failed_error`

      - `mcp_server_name: String`

        Name of the MCP server that failed to connect.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

      Authentication to an MCP server failed.

      - `type: :mcp_authentication_failed_error`

      - `mcp_server_name: String`

        Name of the MCP server that failed authentication.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsBillingErrorObject`

      The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

      - `type: :billing_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

      An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

      - `type: :credential_host_unreachable_error`

      - `credential_id: String`

        ID of the affected credential.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

      - `vault_id: String`

        ID of the vault containing the affected credential.

    - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

      The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

      - `type: :tool_use_limit_reached_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

      The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

      - `type: :compaction_limit_reached_error`

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

      The repository host rejected the credentials, or required credentials and received none.

      - `type: :repository_authentication_error`

      - `message: String`

        Human-readable error description.

      - `repository_url: String | nil`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

      The repository host refused access to the repository.

      - `type: :repository_forbidden_error`

      - `message: String`

        Human-readable error description.

      - `repository_url: String | nil`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

      The repository host reported the repository as not found.

      - `type: :repository_not_found_error`

      - `message: String`

        Human-readable error description.

      - `repository_url: String | nil`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

      The requested branch or commit does not exist in the repository.

      - `type: :repository_checkout_error`

      - `message: String`

        Human-readable error description.

      - `repository_url: String | nil`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsRepositoryCloneErrorObject`

      The repository could not be cloned.

      - `type: :repository_clone_error`

      - `message: String`

        Human-readable error description.

      - `repository_url: String | nil`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

      The agent went on without an image or document, because its URL could not be downloaded.

      - `type: :media_download_failed_error`

      - `content_index: Integer | nil`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `event_id: String | nil`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

      The agent went on without an image or document, because its content could not be read.

      - `type: :media_processing_failed_error`

      - `content_index: Integer | nil`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `event_id: String | nil`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

      The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

      - `type: :image_dimensions_too_large_error`

      - `content_index: Integer | nil`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `event_id: String | nil`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsFileNotFoundErrorObject`

      The agent went on without an image or document, because its File no longer exists or the session cannot access it.

      - `type: :file_not_found_error`

      - `content_index: Integer | nil`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `event_id: String | nil`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `class BetaManagedAgentsMediaRejectedErrorObject`

      The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

      - `type: :media_rejected_error`

      - `content_index: Integer | nil`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `event_id: String | nil`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `message: String`

        Human-readable error description.

      - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `class BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `class BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `class BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

  - `processed_at: Time`

    Timestamp when the error occurred.

    format: date-time

### Beta Managed Agents Session Event

- `type BetaManagedAgentsSessionEvent = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 39 more`

  Union type for all event types in a session.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: :"user.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

    - `processed_at: optional Time | nil`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: :"user.interrupt"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: optional Time | nil`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: :"user.tool_confirmation"`

    - `id: String`

      Unique identifier for this event.

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: optional Time | nil`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: :"agent.custom_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the custom tool being called.

    - `processed_at: Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `:allow`

      - `:ask`

      - `:deny`

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: :always_allow`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: :always_ask`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: :auto`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: :allow`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: :ask`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: :deny`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: :"agent.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: :"agent.thinking"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: :"agent.mcp_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `mcp_server_name: String`

      Name of the MCP server providing the tool.

    - `name: String`

      Name of the MCP tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: :"agent.mcp_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `mcp_tool_use_id: String`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: :"agent.tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the agent tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: :"agent.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: :"agent.thread_message_received"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: String`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: Time`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: optional String | nil`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: :"agent.thread_message_sent"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: String`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: optional String | nil`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: :"agent.thread_context_compacted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: :"session.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | 17 more`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: :unknown_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: :retrying`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: :exhausted`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: :terminal`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: :model_overloaded_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: :model_rate_limited_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: :model_request_failed_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: :mcp_connection_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed to connect.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: :mcp_authentication_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed authentication.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: :billing_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: :credential_host_unreachable_error`

        - `credential_id: String`

          ID of the affected credential.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: String`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :tool_use_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :compaction_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: :repository_authentication_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: :repository_forbidden_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: :repository_not_found_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: :repository_checkout_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: :repository_clone_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: :media_download_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: :media_processing_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: :image_dimensions_too_large_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: :file_not_found_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: :media_rejected_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: Time`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: :"session.status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: :"session.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: :"session.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: :refusal`

      - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `:cyber`

        - `:bio`

        - `:frontier_llm`

        - `:reasoning_extraction`

        - `:general_harms`

        - `:cryptanalysis`

      - `explanation: String | nil`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: :end_turn`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: :requires_action`

        - `event_ids: Array[String]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: :retries_exhausted`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: :budget_reached`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: :refusal`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: :"session.status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: :"session.thread_created"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the callable agent the thread runs.

    - `processed_at: Time`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: String`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: String | nil`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: :"span.outcome_evaluation_start"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: :"span.outcome_evaluation_end"`

    - `id: String`

      Unique identifier for this event.

    - `explanation: String`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: String`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: String`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: Integer`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: Integer`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: Integer`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: Integer`

        Output tokens generated by this request.

        format: int32

      - `speed: optional :standard | :fast | nil`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `:standard`

        - `:fast`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: :"span.model_request_start"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: :"span.model_request_end"`

    - `id: String`

      Unique identifier for this event.

    - `is_error: bool | nil`

      Whether the model request resulted in an error.

    - `model_request_start_id: String`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: Time`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: :"span.outcome_evaluation_ongoing"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: :"user.define_outcome"`

    - `id: String`

      Unique identifier for this event.

    - `description: String`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Integer | nil`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: String`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: :"session.deleted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_running"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: :"session.updated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the update was applied.

      format: date-time

    - `agent: optional BetaManagedAgentsSessionAgent | nil`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: :agent`

      - `id: String`

      - `description: String | nil`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: :aws_role`

          - `role_arn: String`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: :service_account`

      - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: :url`

        - `name: String`

        - `url: String`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `id: BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `:"claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `:"claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `:"claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `:"claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `:"claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `:"claude-sonnet-5"`

            Efficient model for coding and agents

          - `:"claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `:"claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `:"claude-haiku-4-5"`

          - `:"claude-haiku-4-5-20251001"`

          - `:"claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `String = String`

        - `effort: optional BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | 2 more`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: :low`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: :medium`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: :high`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: :xhigh`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: :max`

        - `inference_geo: optional String`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: optional :standard | :fast`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `:standard`

          - `:fast`

      - `multiagent: BetaManagedAgentsSessionMultiagent | nil`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: :coordinator`

          - `agents: Array[BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: :agent`

              - `id: String`

              - `description: String | nil`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: :url`

                - `name: String`

                - `url: String`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: String`

              - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: :anthropic`

                  - `skill_id: String`

                  - `version: String`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: :custom`

                  - `skill_id: String`

                  - `version: String`

              - `system_: String | nil`

              - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: :agent_toolset_20260401`

                  - `configs: Array[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: :bash`

                      - `enabled: bool`

                      - `name: :bash`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: :always_allow`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: :always_ask`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: :auto`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: :edit`

                      - `enabled: bool`

                      - `name: :edit`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: :read`

                      - `enabled: bool`

                      - `name: :read`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: :write`

                      - `enabled: bool`

                      - `name: :write`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: :glob`

                      - `enabled: bool`

                      - `name: :glob`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: :grep`

                      - `enabled: bool`

                      - `name: :grep`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: :web_fetch`

                      - `enabled: bool`

                      - `name: :web_fetch`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: BetaManagedAgentsWebFetchURLSources | nil`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: :all`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: :none`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: :only`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: :except`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput | nil`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `max_content_tokens: optional Integer | nil`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: :web_search`

                      - `enabled: bool`

                      - `name: :web_search`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `user_location: optional BetaManagedAgentsUserLocation | nil`

                        Approximate user location for search result localization.

                        - `type: :approximate`

                          Location precision. Only "approximate" is supported.

                        - `city: optional String | nil`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: optional String | nil`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: optional String | nil`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: optional String | nil`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: :mcp_toolset`

                  - `configs: Array[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: String`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: String`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: :custom`

                  - `description: String`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: :object`

                    - `properties: optional Hash[Symbol, untyped] | nil`

                    - `required: optional Array[String] | nil`

                  - `name: String`

                  - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: Integer`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: :advisor`

              - `model: String`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: :multiagent_20261001`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: :enabled`

              - `model: String`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: :disabled`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: :enabled`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: :disabled`

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: :disabled`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: :disabled`

      - `name: String`

      - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system_: String | nil`

      - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: Integer`

        format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: :limit`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: String`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: optional Hash[Symbol, String]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: optional String | nil`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: :"system.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `processed_at: optional Time | nil`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: :"session.usage"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: optional Float`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: optional BetaManagedAgentsCacheCreationUsage`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: optional Integer`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: optional Integer`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: optional Integer`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: optional Integer`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: optional BetaMonetaryAmount`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: optional Integer`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: optional BetaManagedAgentsServerToolUsage`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: optional Integer`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: optional Integer`

          Number of server-executed web search requests.

          format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: :"workflow_run.created"`

    - `id: String`

      Unique identifier for this event.

    - `description: String | nil`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: String`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: Array[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: String`

        Unique identifier for the phase.

      - `description: String | nil`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: String`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: :"workflow_run.status_ended"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: :completed`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: :error`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: :timeout_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: :program_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: :unknown_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: :thread_limit_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: :max_workflow_runs_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: :stopped`

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: :"workflow_run.phase_started"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: :"workflow_run.phase_ended"`

    - `id: String`

      Unique identifier for this event.

    - `phase_started_id: String`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: :"workflow_run.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: :"workflow_run.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: :"workflow_run.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String | nil`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents Session Event Type

- `type BetaManagedAgentsSessionEventType = :"user.message" | :"user.interrupt" | :"user.tool_confirmation" | 38 more`

  The `type` of a session event.

  - `:"user.message"`

  - `:"user.interrupt"`

  - `:"user.tool_confirmation"`

  - `:"user.custom_tool_result"`

  - `:"agent.custom_tool_use"`

  - `:"agent.message"`

  - `:"agent.thinking"`

  - `:"agent.mcp_tool_use"`

  - `:"agent.mcp_tool_result"`

  - `:"agent.tool_use"`

  - `:"agent.tool_result"`

  - `:"agent.thread_message_received"`

  - `:"agent.thread_message_sent"`

  - `:"agent.thread_context_compacted"`

  - `:"session.error"`

  - `:"session.status_rescheduled"`

  - `:"session.status_running"`

  - `:"session.status_idle"`

  - `:"session.status_terminated"`

  - `:"session.thread_created"`

  - `:"span.outcome_evaluation_start"`

  - `:"span.outcome_evaluation_end"`

  - `:"span.model_request_start"`

  - `:"span.model_request_end"`

  - `:"span.outcome_evaluation_ongoing"`

  - `:"user.define_outcome"`

  - `:"session.thread_status_running"`

  - `:"session.thread_status_idle"`

  - `:"session.thread_status_terminated"`

  - `:"user.tool_result"`

  - `:"session.thread_status_rescheduled"`

  - `:"session.updated"`

  - `:"system.message"`

  - `:"session.usage"`

  - `:"workflow_run.created"`

  - `:"workflow_run.status_running"`

  - `:"workflow_run.status_idle"`

  - `:"workflow_run.status_ended"`

  - `:"workflow_run.error"`

  - `:"workflow_run.phase_started"`

  - `:"workflow_run.phase_ended"`

### Beta Managed Agents Session Refusal

- `class BetaManagedAgentsSessionRefusal`

  The turn ended because the model's response was refused, for example by a safety classifier.

  - `type: :refusal`

### Beta Managed Agents Session Refusal Stop Details

- `class BetaManagedAgentsSessionRefusalStopDetails`

  Structured information about a refusal.

  - `type: :refusal`

  - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

    The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

    - `:cyber`

    - `:bio`

    - `:frontier_llm`

    - `:reasoning_extraction`

    - `:general_harms`

    - `:cryptanalysis`

  - `explanation: String | nil`

    Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

### Beta Managed Agents Session Requires Action

- `class BetaManagedAgentsSessionRequiresAction`

  The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

  - `type: :requires_action`

  - `event_ids: Array[String]`

    The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

### Beta Managed Agents Session Retries Exhausted

- `class BetaManagedAgentsSessionRetriesExhausted`

  The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

  - `type: :retries_exhausted`

### Beta Managed Agents Session Status Idle Event

- `class BetaManagedAgentsSessionStatusIdleEvent`

  Indicates the agent has paused and is awaiting user input.

  - `type: :"session.status_idle"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp of status change.

    format: date-time

  - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

    Structured information about why the session stopped. `null` when there is nothing more to report.

    - `type: :refusal`

    - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

      The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

      - `:cyber`

      - `:bio`

      - `:frontier_llm`

      - `:reasoning_extraction`

      - `:general_harms`

      - `:cryptanalysis`

    - `explanation: String | nil`

      Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

  - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

    - `class BetaManagedAgentsSessionEndTurn`

      The agent completed its turn naturally and is ready for the next user message.

      - `type: :end_turn`

    - `class BetaManagedAgentsSessionRequiresAction`

      The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type: :requires_action`

      - `event_ids: Array[String]`

        The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

    - `class BetaManagedAgentsSessionRetriesExhausted`

      The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type: :retries_exhausted`

    - `class BetaManagedAgentsSessionBudgetReached`

      The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type: :budget_reached`

    - `class BetaManagedAgentsSessionRefusal`

      The turn ended because the model's response was refused, for example by a safety classifier.

      - `type: :refusal`

### Beta Managed Agents Session Status Rescheduled Event

- `class BetaManagedAgentsSessionStatusRescheduledEvent`

  Indicates the session is recovering from an error state and is rescheduled for execution.

  - `type: :"session.status_rescheduled"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Status Running Event

- `class BetaManagedAgentsSessionStatusRunningEvent`

  Indicates the session is actively running and the agent is working.

  - `type: :"session.status_running"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Status Terminated Event

- `class BetaManagedAgentsSessionStatusTerminatedEvent`

  Indicates the session has terminated, either due to an error or completion.

  - `type: :"session.status_terminated"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Thread Created Event

- `class BetaManagedAgentsSessionThreadCreatedEvent`

  Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

  - `type: :"session.thread_created"`

  - `id: String`

    Unique identifier for this event.

  - `agent_name: String`

    Name of the callable agent the thread runs.

  - `processed_at: Time`

    Timestamp when the thread was created.

    format: date-time

  - `session_thread_id: String`

    Public `sthr_` ID of the newly created thread.

  - `workflow_run_id: String | nil`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Beta Managed Agents Session Thread Status Idle Event

- `class BetaManagedAgentsSessionThreadStatusIdleEvent`

  A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `type: :"session.thread_status_idle"`

  - `id: String`

    Unique identifier for this event.

  - `agent_name: String`

    Name of the agent the thread runs.

  - `processed_at: Time`

    Timestamp of the status transition.

    format: date-time

  - `session_thread_id: String`

    Public sthr_ ID of the thread that went idle.

  - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

    Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `type: :refusal`

    - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

      The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

      - `:cyber`

      - `:bio`

      - `:frontier_llm`

      - `:reasoning_extraction`

      - `:general_harms`

      - `:cryptanalysis`

    - `explanation: String | nil`

      Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

  - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

    - `class BetaManagedAgentsSessionEndTurn`

      The agent completed its turn naturally and is ready for the next user message.

      - `type: :end_turn`

    - `class BetaManagedAgentsSessionRequiresAction`

      The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type: :requires_action`

      - `event_ids: Array[String]`

        The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

    - `class BetaManagedAgentsSessionRetriesExhausted`

      The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type: :retries_exhausted`

    - `class BetaManagedAgentsSessionBudgetReached`

      The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type: :budget_reached`

    - `class BetaManagedAgentsSessionRefusal`

      The turn ended because the model's response was refused, for example by a safety classifier.

      - `type: :refusal`

### Beta Managed Agents Session Thread Status Rescheduled Event

- `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

  A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `type: :"session.thread_status_rescheduled"`

  - `id: String`

    Unique identifier for this event.

  - `agent_name: String`

    Name of the agent the thread runs.

  - `processed_at: Time`

    Timestamp of the status transition.

    format: date-time

  - `session_thread_id: String`

    Public sthr_ ID of the thread that is retrying.

### Beta Managed Agents Session Thread Status Running Event

- `class BetaManagedAgentsSessionThreadStatusRunningEvent`

  A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `type: :"session.thread_status_running"`

  - `id: String`

    Unique identifier for this event.

  - `agent_name: String`

    Name of the agent the thread runs.

  - `processed_at: Time`

    Timestamp of the status transition.

    format: date-time

  - `session_thread_id: String`

    Public sthr_ ID of the thread that started running.

### Beta Managed Agents Session Thread Status Terminated Event

- `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

  A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `type: :"session.thread_status_terminated"`

  - `id: String`

    Unique identifier for this event.

  - `agent_name: String`

    Name of the agent the thread runs.

  - `processed_at: Time`

    Timestamp of the status transition.

    format: date-time

  - `session_thread_id: String`

    Public sthr_ ID of the thread that terminated.

### Beta Managed Agents Session Usage Snapshot

- `class BetaManagedAgentsSessionUsageSnapshot`

  Point-in-time snapshot of a session's cumulative usage.

  - `active_seconds: optional Float`

    Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

    format: double

  - `cache_creation: optional BetaManagedAgentsCacheCreationUsage`

    Tokens used to create prompt cache entries, broken down by cache TTL.

    - `ephemeral_1h_input_tokens: optional Integer`

      Tokens used to create 1-hour ephemeral cache entries.

      format: int64

    - `ephemeral_5m_input_tokens: optional Integer`

      Tokens used to create 5-minute ephemeral cache entries.

      format: int64

  - `cache_read_input_tokens: optional Integer`

    Total tokens read from prompt cache.

    format: int64

  - `input_tokens: optional Integer`

    Total input tokens consumed across all turns.

    format: int64

  - `list_cost: optional BetaMonetaryAmount`

    Cumulative list cost of the session across all turns, priced at public list rates.

    - `amount: String`

      Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

      maxLength: 19, pattern: ^(0|[1-9]\d*)$

    - `currency: BetaCurrency`

      Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

  - `output_tokens: optional Integer`

    Total output tokens generated across all turns.

    format: int64

  - `server_tool_use: optional BetaManagedAgentsServerToolUsage`

    Cumulative server-executed tool usage across all turns.

    - `web_fetch_requests: optional Integer`

      Number of server-executed web fetch requests.

      format: int32

    - `web_search_requests: optional Integer`

      Number of server-executed web search requests.

      format: int32

### Beta Managed Agents Span Model Request End Event

- `class BetaManagedAgentsSpanModelRequestEndEvent`

  Emitted when a model request completes.

  - `type: :"span.model_request_end"`

  - `id: String`

    Unique identifier for this event.

  - `is_error: bool | nil`

    Whether the model request resulted in an error.

  - `model_request_start_id: String`

    The id of the corresponding `span.model_request_start` event.

  - `model_usage: BetaManagedAgentsSpanModelUsage`

    Token usage for this model request.

    - `cache_creation_input_tokens: Integer`

      Tokens used to create prompt cache in this request.

      format: int32

    - `cache_read_input_tokens: Integer`

      Tokens read from prompt cache in this request.

      format: int32

    - `input_tokens: Integer`

      Input tokens consumed by this request.

      format: int32

    - `output_tokens: Integer`

      Output tokens generated by this request.

      format: int32

    - `speed: optional :standard | :fast | nil`

      Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

      - `:standard`

      - `:fast`

  - `processed_at: Time`

    Timestamp when the model request completed.

    format: date-time

### Beta Managed Agents Span Model Request Start Event

- `class BetaManagedAgentsSpanModelRequestStartEvent`

  Emitted when a model request is initiated by the agent.

  - `type: :"span.model_request_start"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when the model request started.

    format: date-time

### Beta Managed Agents Span Model Usage

- `class BetaManagedAgentsSpanModelUsage`

  Token usage for a single model request.

  - `cache_creation_input_tokens: Integer`

    Tokens used to create prompt cache in this request.

    format: int32

  - `cache_read_input_tokens: Integer`

    Tokens read from prompt cache in this request.

    format: int32

  - `input_tokens: Integer`

    Input tokens consumed by this request.

    format: int32

  - `output_tokens: Integer`

    Output tokens generated by this request.

    format: int32

  - `speed: optional :standard | :fast | nil`

    Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

    - `:standard`

    - `:fast`

### Beta Managed Agents Span Outcome Evaluation End Event

- `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

  Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

  - `type: :"span.outcome_evaluation_end"`

  - `id: String`

    Unique identifier for this event.

  - `explanation: String`

    Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

  - `iteration: Integer`

    0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

    format: int32

  - `outcome_evaluation_start_id: String`

    The id of the corresponding `span.outcome_evaluation_start` event.

  - `outcome_id: String`

    The `outc_` ID of the outcome being evaluated.

  - `processed_at: Time`

    Timestamp when outcome evaluation ended.

    format: date-time

  - `result: String`

    Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

  - `usage: BetaManagedAgentsSpanModelUsage`

    Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

    - `cache_creation_input_tokens: Integer`

      Tokens used to create prompt cache in this request.

      format: int32

    - `cache_read_input_tokens: Integer`

      Tokens read from prompt cache in this request.

      format: int32

    - `input_tokens: Integer`

      Input tokens consumed by this request.

      format: int32

    - `output_tokens: Integer`

      Output tokens generated by this request.

      format: int32

    - `speed: optional :standard | :fast | nil`

      Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

      - `:standard`

      - `:fast`

### Beta Managed Agents Span Outcome Evaluation Ongoing Event

- `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

  Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

  - `type: :"span.outcome_evaluation_ongoing"`

  - `id: String`

    Unique identifier for this event.

  - `iteration: Integer`

    0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

    format: int32

  - `outcome_id: String`

    The `outc_` ID of the outcome being evaluated.

  - `processed_at: Time`

    Timestamp when this heartbeat was emitted.

    format: date-time

### Beta Managed Agents Span Outcome Evaluation Start Event

- `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

  Emitted when an outcome evaluation cycle begins.

  - `type: :"span.outcome_evaluation_start"`

  - `id: String`

    Unique identifier for this event.

  - `iteration: Integer`

    0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

    format: int32

  - `outcome_id: String`

    The `outc_` ID of the outcome being evaluated.

  - `processed_at: Time`

    Timestamp when outcome evaluation started.

    format: date-time

### Beta Managed Agents Stream Session Events

- `type BetaManagedAgentsStreamSessionEvents = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | 41 more`

  Server-sent event in the session stream.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: :"user.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: :image`

        - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: :base64`

            - `data: String`

              Base64-encoded image data.

              minLength: 1

            - `media_type: String`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: :document`

        - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: :base64`

            - `data: String`

              Base64-encoded document data.

              minLength: 1

            - `media_type: String`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: :text`

            - `data: String`

              The plain text content.

              minLength: 1

            - `media_type: :"text/plain"`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: :url`

            - `url: String`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: :file`

            - `file_id: String`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional String | nil`

          Additional context about the document for the model.

        - `title: optional String | nil`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: :redacted`

    - `processed_at: optional Time | nil`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: :"user.interrupt"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: optional Time | nil`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: :"user.tool_confirmation"`

    - `id: String`

      Unique identifier for this event.

    - `result: :allow | :deny`

      The confirmation result: 'allow' or 'deny'.

      - `:allow`

      - `:deny`

    - `tool_use_id: String`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: optional String | nil`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: optional Time | nil`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: :"user.custom_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `custom_tool_use_id: String`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: :search_result`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: Array[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: :text`

          - `text: String`

            The text content.

            minLength: 1

        - `source: String`

          The URL source of the search result.

          minLength: 1

        - `title: String`

          The title of the search result.

          minLength: 1

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: :"agent.custom_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the custom tool being called.

    - `processed_at: Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `:allow`

      - `:ask`

      - `:deny`

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: :always_allow`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: :always_ask`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: :auto`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: :allow`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: :ask`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: :deny`

            - `reason_code: String`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: :"agent.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: :"agent.thinking"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: :"agent.mcp_tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `mcp_server_name: String`

      Name of the MCP server providing the tool.

    - `name: String`

      Name of the MCP tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: :"agent.mcp_tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `mcp_tool_use_id: String`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: :"agent.tool_use"`

    - `id: String`

      Unique identifier for this event.

    - `input: Hash[Symbol, untyped]`

      Input parameters for the tool call.

    - `name: String`

      Name of the agent tool being used.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: optional BetaManagedAgentsAgentEvaluatedPermission`

      The evaluated permission policy for this tool invocation.

    - `evaluation: optional BetaManagedAgentsAgentToolEvaluation`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: optional String | nil`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: :"agent.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: :"agent.thread_message_received"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: String`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: Time`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: optional String | nil`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: :"agent.thread_message_sent"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: Time`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: String`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: optional String | nil`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: :"agent.thread_context_compacted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: :"session.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | 17 more`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: :unknown_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: :retrying`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: :exhausted`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: :terminal`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: :model_overloaded_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: :model_rate_limited_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: :model_request_failed_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: :mcp_connection_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed to connect.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: :mcp_authentication_failed_error`

        - `mcp_server_name: String`

          Name of the MCP server that failed authentication.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: :billing_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: :credential_host_unreachable_error`

        - `credential_id: String`

          ID of the affected credential.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: String`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :tool_use_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: :compaction_limit_reached_error`

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: :repository_authentication_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: :repository_forbidden_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: :repository_not_found_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: :repository_checkout_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: :repository_clone_error`

        - `message: String`

          Human-readable error description.

        - `repository_url: String | nil`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: :media_download_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: :media_processing_failed_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: :image_dimensions_too_large_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: :file_not_found_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: :media_rejected_error`

        - `content_index: Integer | nil`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: String | nil`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: String`

          Human-readable error description.

        - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: Time`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: :"session.status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: :"session.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: :"session.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: :refusal`

      - `category: :cyber | :bio | :frontier_llm | 3 more | nil`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `:cyber`

        - `:bio`

        - `:frontier_llm`

        - `:reasoning_extraction`

        - `:general_harms`

        - `:cryptanalysis`

      - `explanation: String | nil`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: :end_turn`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: :requires_action`

        - `event_ids: Array[String]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: :retries_exhausted`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: :budget_reached`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: :refusal`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: :"session.status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: :"session.thread_created"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the callable agent the thread runs.

    - `processed_at: Time`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: String`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: String | nil`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: :"span.outcome_evaluation_start"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: :"span.outcome_evaluation_end"`

    - `id: String`

      Unique identifier for this event.

    - `explanation: String`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: String`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: String`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: Integer`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: Integer`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: Integer`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: Integer`

        Output tokens generated by this request.

        format: int32

      - `speed: optional :standard | :fast | nil`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `:standard`

        - `:fast`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: :"span.model_request_start"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: :"span.model_request_end"`

    - `id: String`

      Unique identifier for this event.

    - `is_error: bool | nil`

      Whether the model request resulted in an error.

    - `model_request_start_id: String`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: Time`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: :"span.outcome_evaluation_ongoing"`

    - `id: String`

      Unique identifier for this event.

    - `iteration: Integer`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: String`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: :"user.define_outcome"`

    - `id: String`

      Unique identifier for this event.

    - `description: String`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Integer | nil`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: String`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: :file`

        - `file_id: String`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: :text`

        - `content: String`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: :"session.deleted"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_running"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: BetaManagedAgentsSessionRefusalStopDetails | nil`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | 2 more`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_terminated"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: :"user.tool_result"`

    - `id: String`

      Unique identifier for this event.

    - `tool_use_id: String`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: optional bool | nil`

      Whether the tool execution resulted in an error.

    - `processed_at: optional Time | nil`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: optional String | nil`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: :"session.thread_status_rescheduled"`

    - `id: String`

      Unique identifier for this event.

    - `agent_name: String`

      Name of the agent the thread runs.

    - `processed_at: Time`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: String`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: :"session.updated"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the update was applied.

      format: date-time

    - `agent: optional BetaManagedAgentsSessionAgent | nil`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: :agent`

      - `id: String`

      - `description: String | nil`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: :aws_role`

          - `role_arn: String`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: :service_account`

      - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: :url`

        - `name: String`

        - `url: String`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `id: BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `:"claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `:"claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `:"claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `:"claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `:"claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `:"claude-sonnet-5"`

            Efficient model for coding and agents

          - `:"claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `:"claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `:"claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `:"claude-haiku-4-5"`

          - `:"claude-haiku-4-5-20251001"`

          - `:"claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `:"claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `String = String`

        - `effort: optional BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | 2 more`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: :low`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: :medium`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: :high`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: :xhigh`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: :max`

        - `inference_geo: optional String`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: optional :standard | :fast`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `:standard`

          - `:fast`

      - `multiagent: BetaManagedAgentsSessionMultiagent | nil`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: :coordinator`

          - `agents: Array[BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: :agent`

              - `id: String`

              - `description: String | nil`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: :url`

                - `name: String`

                - `url: String`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: String`

              - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: :anthropic`

                  - `skill_id: String`

                  - `version: String`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: :custom`

                  - `skill_id: String`

                  - `version: String`

              - `system_: String | nil`

              - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: :agent_toolset_20260401`

                  - `configs: Array[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: :bash`

                      - `enabled: bool`

                      - `name: :bash`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: :always_allow`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: :always_ask`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: :auto`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: :edit`

                      - `enabled: bool`

                      - `name: :edit`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: :read`

                      - `enabled: bool`

                      - `name: :read`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: :write`

                      - `enabled: bool`

                      - `name: :write`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: :glob`

                      - `enabled: bool`

                      - `name: :glob`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: :grep`

                      - `enabled: bool`

                      - `name: :grep`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: :web_fetch`

                      - `enabled: bool`

                      - `name: :web_fetch`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: BetaManagedAgentsWebFetchURLSources | nil`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: :all`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: :none`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: :only`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: :except`

                            - `tools: Array[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: :tool_reference`

                                Must be "tool_reference".

                              - `name: String`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | nil`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput | nil`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `max_content_tokens: optional Integer | nil`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: :web_search`

                      - `enabled: bool`

                      - `name: :web_search`

                      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: optional Array[String]`

                      - `blocked_domains: optional Array[String]`

                      - `user_location: optional BetaManagedAgentsUserLocation | nil`

                        Approximate user location for search result localization.

                        - `type: :approximate`

                          Location precision. Only "approximate" is supported.

                        - `city: optional String | nil`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: optional String | nil`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: optional String | nil`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: optional String | nil`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: :mcp_toolset`

                  - `configs: Array[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: String`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: String`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: :custom`

                  - `description: String`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: :object`

                    - `properties: optional Hash[Symbol, untyped] | nil`

                    - `required: optional Array[String] | nil`

                  - `name: String`

                  - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: Integer`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: :advisor`

              - `model: String`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: :multiagent_20261001`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: :enabled`

              - `model: String`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: :disabled`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: :enabled`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: :disabled`

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: :disabled`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: :enabled`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: Array[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: :agent`

                - `id: String`

                - `description: String | nil`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: Array[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: String`

                - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

                - `system_: String | nil`

                - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

                - `version: Integer`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: :disabled`

      - `name: String`

      - `skills: Array[BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system_: String | nil`

      - `tools: Array[BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: Integer`

        format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: :limit`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: String`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: optional Hash[Symbol, String]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: optional String | nil`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: :event_start`

    - `event: BetaManagedAgentsStartEventPreview`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `class BetaManagedAgentsAgentMessagePreview`

        - `type: :"agent.message"`

        - `id: String`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `class BetaManagedAgentsAgentThinkingPreview`

        - `type: :"agent.thinking"`

        - `id: String`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `class BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: :event_delta`

    - `delta: BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `type: :content_delta`

      - `content: BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `index: optional Integer`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `event_id: String`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: :"system.message"`

    - `id: String`

      Unique identifier for this event.

    - `content: Array[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `processed_at: optional Time | nil`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: :"session.usage"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: optional Float`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: optional BetaManagedAgentsCacheCreationUsage`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: optional Integer`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: optional Integer`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: optional Integer`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: optional Integer`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: optional BetaMonetaryAmount`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: optional Integer`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: optional BetaManagedAgentsServerToolUsage`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: optional Integer`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: optional Integer`

          Number of server-executed web search requests.

          format: int32

    - `budget: optional BetaManagedAgentsBudgetLimit | nil`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: :"workflow_run.created"`

    - `id: String`

      Unique identifier for this event.

    - `description: String | nil`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: String`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: Array[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: String`

        Unique identifier for the phase.

      - `description: String | nil`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: String`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: :"workflow_run.status_ended"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: :completed`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: :error`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: :timeout_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: :program_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: :unknown_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: :thread_limit_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: :max_workflow_runs_error`

            - `message: String`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: :stopped`

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: :"workflow_run.phase_started"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: :"workflow_run.phase_ended"`

    - `id: String`

      Unique identifier for this event.

    - `phase_started_id: String`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: String`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: :"workflow_run.status_running"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: :"workflow_run.status_idle"`

    - `id: String`

      Unique identifier for this event.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: :"workflow_run.error"`

    - `id: String`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: Time`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: String | nil`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents System Message Event Params

- `class BetaManagedAgentsSystemMessageEventParams`

  Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

  - `type: :"system.message"`

  - `content: Array[BetaManagedAgentsSystemContentBlock]`

    System content blocks to append. Text-only.

    - `type: :text`

    - `text: String`

      The text content.

      minLength: 1

### Beta Managed Agents Text Block

- `class BetaManagedAgentsTextBlock`

  Regular text content.

  - `type: :text`

  - `text: String`

    The text content.

    minLength: 1

### Beta Managed Agents Text Rubric

- `class BetaManagedAgentsTextRubric`

  Rubric content provided inline as text.

  - `type: :text`

  - `content: String`

    Rubric content. Plain text or markdown — the grader treats it as freeform text.

### Beta Managed Agents Text Rubric Params

- `class BetaManagedAgentsTextRubricParams`

  Rubric content provided inline as text.

  - `type: :text`

  - `content: String`

    Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

    maxLength: 262144

### Beta Managed Agents Thread Limit Workflow Run Error Object

- `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

  The run exceeded the limit on the number of threads that a run can create.

  - `type: :thread_limit_error`

  - `message: String`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Timeout Workflow Run Error Object

- `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

  The run reached its time limit.

  - `type: :timeout_error`

  - `message: String`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Tool Use Limit Reached Error Object

- `class BetaManagedAgentsToolUseLimitReachedErrorObject`

  The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

  - `type: :tool_use_limit_reached_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Unknown Error Object

- `class BetaManagedAgentsUnknownErrorObject`

  An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

  - `type: :unknown_error`

  - `message: String`

    Human-readable error description.

  - `retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal`

    What the client should do next.

    - `class BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `type: :retrying`

    - `class BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `type: :exhausted`

    - `class BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `type: :terminal`

### Beta Managed Agents Unknown Workflow Run Error Object

- `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

  A failure that has no type of its own.

  - `type: :unknown_error`

  - `message: String`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents URL Document Source

- `class BetaManagedAgentsURLDocumentSource`

  Document referenced by URL.

  - `type: :url`

  - `url: String`

    URL of the document to fetch.

    minLength: 1

### Beta Managed Agents URL Image Source

- `class BetaManagedAgentsURLImageSource`

  Image referenced by URL.

  - `type: :url`

  - `url: String`

    URL of the image to fetch.

    minLength: 1

### Beta Managed Agents User Custom Tool Result Event

- `class BetaManagedAgentsUserCustomToolResultEvent`

  Event sent by the client providing the result of a custom tool execution.

  - `type: :"user.custom_tool_result"`

  - `id: String`

    Unique identifier for this event.

  - `custom_tool_use_id: String`

    The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

  - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

    The result content returned by the tool.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `type: :search_result`

      - `citations: BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `enabled: bool`

          Whether citations are enabled for this search result.

      - `content: Array[BetaManagedAgentsSearchResultContent]`

        Array of text content blocks from the search result.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `source: String`

        The URL source of the search result.

        minLength: 1

      - `title: String`

        The title of the search result.

        minLength: 1

  - `is_error: optional bool | nil`

    Whether the tool execution resulted in an error.

  - `processed_at: optional Time | nil`

    Timestamp when this result was processed.

    format: date-time

  - `session_thread_id: optional String | nil`

    Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

### Beta Managed Agents User Custom Tool Result Event Params

- `class BetaManagedAgentsUserCustomToolResultEventParams`

  Parameters for providing the result of a custom tool execution.

  - `type: :"user.custom_tool_result"`

  - `custom_tool_use_id: String`

    The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    minLength: 1, maxLength: 128

  - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

    The result content returned by the tool.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `type: :search_result`

      - `citations: BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `enabled: bool`

          Whether citations are enabled for this search result.

      - `content: Array[BetaManagedAgentsSearchResultContent]`

        Array of text content blocks from the search result.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `source: String`

        The URL source of the search result.

        minLength: 1

      - `title: String`

        The title of the search result.

        minLength: 1

  - `is_error: optional bool | nil`

    Whether the tool execution resulted in an error.

### Beta Managed Agents User Define Outcome Event

- `class BetaManagedAgentsUserDefineOutcomeEvent`

  Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

  - `type: :"user.define_outcome"`

  - `id: String`

    Unique identifier for this event.

  - `description: String`

    What the agent should produce. Copied from the input event.

  - `max_iterations: Integer | nil`

    Evaluate-then-revise cycles before giving up. Default 3, max 20.

    format: int32

  - `outcome_id: String`

    Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

  - `processed_at: Time`

    Timestamp when the outcome was accepted.

    format: date-time

  - `rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric`

    How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

    - `class BetaManagedAgentsFileRubric`

      Rubric referenced by a file uploaded via the Files API.

      - `type: :file`

      - `file_id: String`

        ID of the rubric file.

    - `class BetaManagedAgentsTextRubric`

      Rubric content provided inline as text.

      - `type: :text`

      - `content: String`

        Rubric content. Plain text or markdown — the grader treats it as freeform text.

### Beta Managed Agents User Define Outcome Event Params

- `class BetaManagedAgentsUserDefineOutcomeEventParams`

  Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

  - `type: :"user.define_outcome"`

  - `description: String`

    What the agent should produce. This is the task specification.

  - `rubric: BetaManagedAgentsFileRubricParams | BetaManagedAgentsTextRubricParams`

    How to grade the outcome. Text or file reference.

    - `class BetaManagedAgentsFileRubricParams`

      Rubric referenced by a file uploaded via the Files API.

      - `type: :file`

      - `file_id: String`

        ID of the rubric file.

    - `class BetaManagedAgentsTextRubricParams`

      Rubric content provided inline as text.

      - `type: :text`

      - `content: String`

        Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

        maxLength: 262144

  - `max_iterations: optional Integer | nil`

    Eval→revision cycles before giving up. Default 3, max 20.

    format: int32

### Beta Managed Agents User Interrupt Event

- `class BetaManagedAgentsUserInterruptEvent`

  An interrupt event that pauses agent execution and returns control to the user.

  - `type: :"user.interrupt"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: optional Time | nil`

    Timestamp when the interrupt was processed.

    format: date-time

  - `session_thread_id: optional String | nil`

    If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

### Beta Managed Agents User Interrupt Event Params

- `class BetaManagedAgentsUserInterruptEventParams`

  Parameters for sending an interrupt to pause the agent.

  - `type: :"user.interrupt"`

  - `session_thread_id: optional String | nil`

    If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

### Beta Managed Agents User Message Event

- `class BetaManagedAgentsUserMessageEvent`

  A user message event in the session conversation.

  - `type: :"user.message"`

  - `id: String`

    Unique identifier for this event.

  - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

    Array of content blocks comprising the user message.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `type: :redacted`

  - `processed_at: optional Time | nil`

    Timestamp when the agent finished processing this message.

    format: date-time

### Beta Managed Agents User Message Event Params

- `class BetaManagedAgentsUserMessageEventParams`

  Parameters for sending a user message to the session.

  - `type: :"user.message"`

  - `content: Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock]`

    Array of content blocks for the user message.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `type: :redacted`

### Beta Managed Agents User Tool Confirmation Event

- `class BetaManagedAgentsUserToolConfirmationEvent`

  A tool confirmation event that approves or denies a pending tool execution.

  - `type: :"user.tool_confirmation"`

  - `id: String`

    Unique identifier for this event.

  - `result: :allow | :deny`

    The confirmation result: 'allow' or 'deny'.

    - `:allow`

    - `:deny`

  - `tool_use_id: String`

    The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

  - `deny_message: optional String | nil`

    Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

    maxLength: 10000

  - `processed_at: optional Time | nil`

    Timestamp when the confirmation was processed.

    format: date-time

  - `session_thread_id: optional String | nil`

    Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

### Beta Managed Agents User Tool Confirmation Event Params

- `class BetaManagedAgentsUserToolConfirmationEventParams`

  Parameters for confirming or denying a tool execution request.

  - `type: :"user.tool_confirmation"`

  - `result: :allow | :deny`

    The confirmation result: 'allow' or 'deny'.

    - `:allow`

    - `:deny`

  - `tool_use_id: String`

    The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    minLength: 1, maxLength: 128

  - `deny_message: optional String | nil`

    Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

    maxLength: 10000

### Beta Managed Agents User Tool Result Event Params

- `class BetaManagedAgentsUserToolResultEventParams`

  Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

  - `type: :"user.tool_result"`

  - `tool_use_id: String`

    The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=ruby#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    minLength: 1, maxLength: 128

  - `content: optional Array[BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock]`

    The result content returned by the tool.

    - `class BetaManagedAgentsTextBlock`

      Regular text content.

      - `type: :text`

      - `text: String`

        The text content.

        minLength: 1

    - `class BetaManagedAgentsImageBlock`

      Image content specified directly as base64 data or as a reference via a URL.

      - `type: :image`

      - `source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource`

        The source of the image data.

        - `class BetaManagedAgentsBase64ImageSource`

          Base64-encoded image data.

          - `type: :base64`

          - `data: String`

            Base64-encoded image data.

            minLength: 1

          - `media_type: String`

            MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

            minLength: 1

        - `class BetaManagedAgentsURLImageSource`

          Image referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the image to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileImageSource`

          Image referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

    - `class BetaManagedAgentsDocumentBlock`

      Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type: :document`

      - `source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource`

        The source of the document data.

        - `class BetaManagedAgentsBase64DocumentSource`

          Base64-encoded document data.

          - `type: :base64`

          - `data: String`

            Base64-encoded document data.

            minLength: 1

          - `media_type: String`

            MIME type of the document (e.g., "application/pdf").

            minLength: 1

        - `class BetaManagedAgentsPlainTextDocumentSource`

          Plain text document content.

          - `type: :text`

          - `data: String`

            The plain text content.

            minLength: 1

          - `media_type: :"text/plain"`

            MIME type of the text content. Must be "text/plain".

        - `class BetaManagedAgentsURLDocumentSource`

          Document referenced by URL.

          - `type: :url`

          - `url: String`

            URL of the document to fetch.

            minLength: 1

        - `class BetaManagedAgentsFileDocumentSource`

          Document referenced by file ID.

          - `type: :file`

          - `file_id: String`

            ID of a previously uploaded file.

            minLength: 1

      - `context: optional String | nil`

        Additional context about the document for the model.

      - `title: optional String | nil`

        The title of the document.

    - `class BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `type: :search_result`

      - `citations: BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `enabled: bool`

          Whether citations are enabled for this search result.

      - `content: Array[BetaManagedAgentsSearchResultContent]`

        Array of text content blocks from the search result.

        - `type: :text`

        - `text: String`

          The text content.

          minLength: 1

      - `source: String`

        The URL source of the search result.

        minLength: 1

      - `title: String`

        The title of the search result.

        minLength: 1

  - `is_error: optional bool | nil`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Workflow Run Created Event

- `class BetaManagedAgentsWorkflowRunCreatedEvent`

  A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

  - `type: :"workflow_run.created"`

  - `id: String`

    Unique identifier for this event.

  - `description: String | nil`

    Description that the agent gave the run, passed on as written, or `null` if it gave none.

  - `name: String`

    Name that the agent gave the run, passed on as written, or a name that the server assigned.

  - `phases: Array[BetaManagedAgentsWorkflowRunPhase]`

    The phases that the run's plan declares, in the plan's order. Can be empty.

    - `id: String`

      Unique identifier for the phase.

    - `description: String | nil`

      Description that the agent gave the phase, passed on as written, or `null` if it gave none.

    - `name: String`

      Name that the agent gave the phase, passed on as written.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Error Event

- `class BetaManagedAgentsWorkflowRunErrorEvent`

  A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

  - `type: :"workflow_run.error"`

  - `id: String`

    Unique identifier for this event.

  - `error: BetaManagedAgentsWorkflowRunErrorObject`

    Why the run did not finish, or was not created.

    - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

      The run reached its time limit.

      - `type: :timeout_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

      The plan, a program that the agent wrote, failed, or the server refused it.

      - `type: :program_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

      A failure that has no type of its own.

      - `type: :unknown_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

      The run exceeded the limit on the number of threads that a run can create.

      - `type: :thread_limit_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

      No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

      - `type: :max_workflow_runs_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String | nil`

    Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents Workflow Run Error Object

- `type BetaManagedAgentsWorkflowRunErrorObject = BetaManagedAgentsTimeoutWorkflowRunErrorObject | BetaManagedAgentsProgramWorkflowRunErrorObject | BetaManagedAgentsUnknownWorkflowRunErrorObject | 2 more`

  Why a workflow run did not finish, or was not created. More types may be added. On `workflow_run.status_ended`, for a `type` you do not recognize, rely on the event's `result.type`.

  - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

    The run reached its time limit.

    - `type: :timeout_error`

    - `message: String`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

    The plan, a program that the agent wrote, failed, or the server refused it.

    - `type: :program_error`

    - `message: String`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

    A failure that has no type of its own.

    - `type: :unknown_error`

    - `message: String`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

    The run exceeded the limit on the number of threads that a run can create.

    - `type: :thread_limit_error`

    - `message: String`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

    No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

    - `type: :max_workflow_runs_error`

    - `message: String`

      Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Workflow Run Phase

- `class BetaManagedAgentsWorkflowRunPhase`

  A phase that a workflow run's plan declares.

  - `id: String`

    Unique identifier for the phase.

  - `description: String | nil`

    Description that the agent gave the phase, passed on as written, or `null` if it gave none.

  - `name: String`

    Name that the agent gave the phase, passed on as written.

### Beta Managed Agents Workflow Run Phase Ended Event

- `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

  A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

  - `type: :"workflow_run.phase_ended"`

  - `id: String`

    Unique identifier for this event.

  - `phase_started_id: String`

    Identifier of the `workflow_run.phase_started` event that opened the phase.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `workflow_run_phase_id: String`

    Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

### Beta Managed Agents Workflow Run Phase Started Event

- `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

  A workflow run's plan entered a phase.

  - `type: :"workflow_run.phase_started"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `workflow_run_phase_id: String`

    Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

### Beta Managed Agents Workflow Run Result

- `type BetaManagedAgentsWorkflowRunResult = BetaManagedAgentsWorkflowRunResultCompleted | BetaManagedAgentsWorkflowRunResultErrorObject | BetaManagedAgentsWorkflowRunResultStopped`

  How a workflow run ended.

  - `class BetaManagedAgentsWorkflowRunResultCompleted`

    The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

    - `type: :completed`

  - `class BetaManagedAgentsWorkflowRunResultErrorObject`

    The run failed or reached its time limit.

    - `type: :error`

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish.

      - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

        The run reached its time limit.

        - `type: :timeout_error`

        - `message: String`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

        The plan, a program that the agent wrote, failed, or the server refused it.

        - `type: :program_error`

        - `message: String`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

        A failure that has no type of its own.

        - `type: :unknown_error`

        - `message: String`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

        The run exceeded the limit on the number of threads that a run can create.

        - `type: :thread_limit_error`

        - `message: String`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

        No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

        - `type: :max_workflow_runs_error`

        - `message: String`

          Short explanation written by the server. It never contains content from the run or its agents.

  - `class BetaManagedAgentsWorkflowRunResultStopped`

    The agent stopped the run.

    - `type: :stopped`

### Beta Managed Agents Workflow Run Result Completed

- `class BetaManagedAgentsWorkflowRunResultCompleted`

  The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

  - `type: :completed`

### Beta Managed Agents Workflow Run Result Error Object

- `class BetaManagedAgentsWorkflowRunResultErrorObject`

  The run failed or reached its time limit.

  - `type: :error`

  - `error: BetaManagedAgentsWorkflowRunErrorObject`

    Why the run did not finish.

    - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

      The run reached its time limit.

      - `type: :timeout_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

      The plan, a program that the agent wrote, failed, or the server refused it.

      - `type: :program_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

      A failure that has no type of its own.

      - `type: :unknown_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

      The run exceeded the limit on the number of threads that a run can create.

      - `type: :thread_limit_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

      No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

      - `type: :max_workflow_runs_error`

      - `message: String`

        Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Workflow Run Result Stopped

- `class BetaManagedAgentsWorkflowRunResultStopped`

  The agent stopped the run.

  - `type: :stopped`

### Beta Managed Agents Workflow Run Status Ended Event

- `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

  A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

  - `type: :"workflow_run.status_ended"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `result: BetaManagedAgentsWorkflowRunResult`

    How the run ended.

    - `class BetaManagedAgentsWorkflowRunResultCompleted`

      The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

      - `type: :completed`

    - `class BetaManagedAgentsWorkflowRunResultErrorObject`

      The run failed or reached its time limit.

      - `type: :error`

      - `error: BetaManagedAgentsWorkflowRunErrorObject`

        Why the run did not finish.

        - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

          The run reached its time limit.

          - `type: :timeout_error`

          - `message: String`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

          The plan, a program that the agent wrote, failed, or the server refused it.

          - `type: :program_error`

          - `message: String`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

          A failure that has no type of its own.

          - `type: :unknown_error`

          - `message: String`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

          The run exceeded the limit on the number of threads that a run can create.

          - `type: :thread_limit_error`

          - `message: String`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

          No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

          - `type: :max_workflow_runs_error`

          - `message: String`

            Short explanation written by the server. It never contains content from the run or its agents.

    - `class BetaManagedAgentsWorkflowRunResultStopped`

      The agent stopped the run.

      - `type: :stopped`

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Status Idle Event

- `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

  A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

  - `type: :"workflow_run.status_idle"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Status Running Event

- `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

  A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

  - `type: :"workflow_run.status_running"`

  - `id: String`

    Unique identifier for this event.

  - `processed_at: Time`

    Timestamp when this event was processed.

    format: date-time

  - `workflow_run_id: String`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.
