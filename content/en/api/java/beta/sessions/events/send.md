---
title: Send Events
url: https://platform.claude.com/docs/en/api/java/beta/sessions/events/send
---

# Send Events

See the [Amazon Bedrock version](/docs/en/api/java/beta/bedrock/sessions/events/send.md) of this page.

`BetaManagedAgentsSendSessionEvents beta().sessions().events().send(params, requestOptions = RequestOptions.none())`

**POST** `/v1/sessions/{session_id}/events`

Send Events

## Parameters

- `EventSendParams params`

  - `Optional<String> sessionId` (path parameter)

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

    - `MCP_CLIENT_2026_11_21("mcp-client-2026-11-21")`

    - `PLATFORM_EFS_ATTESTATION_2026_11_05("platform-efs-attestation-2026-11-05")`

    - `RESUMPTION_2026_10_08("resumption-2026-10-08")`

    - `THINKING_DISPLAY_TITLES_2026_12_01("thinking-display-titles-2026-12-01")`

    - `USER_PROFILES_BILLING_2026_10_01("user-profiles-billing-2026-10-01")`

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

  - `List<BetaManagedAgentsEventParams> events`

    Events to send to the `session`.

    - `class BetaManagedAgentsUserMessageEventParams`

      Parameters for sending a user message to the session.

      - `JsonValue type = "user.message"`

      - `List<Content> content`

        Array of content blocks for the user message.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

          - `JsonValue type = "text"`

          - `String text`

            The text content.

            minLength: 1

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `JsonValue type = "image"`

          - `Source source`

            The source of the image data.

            - `class BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `JsonValue type = "base64"`

              - `String data`

                Base64-encoded image data.

                minLength: 1

              - `String mediaType`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `class BetaManagedAgentsUrlImageSource`

              Image referenced by URL.

              - `JsonValue type = "url"`

              - `String url`

                URL of the image to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `JsonValue type = "file"`

              - `String fileId`

                ID of a previously uploaded file.

                minLength: 1

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `JsonValue type = "document"`

          - `Source source`

            The source of the document data.

            - `class BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `JsonValue type = "base64"`

              - `String data`

                Base64-encoded document data.

                minLength: 1

              - `String mediaType`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `class BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `JsonValue type = "text"`

              - `String data`

                The plain text content.

                minLength: 1

              - `JsonValue mediaType = "text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `class BetaManagedAgentsUrlDocumentSource`

              Document referenced by URL.

              - `JsonValue type = "url"`

              - `String url`

                URL of the document to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `JsonValue type = "file"`

              - `String fileId`

                ID of a previously uploaded file.

                minLength: 1

          - `Optional<String> context`

            Additional context about the document for the model.

          - `Optional<String> title`

            The title of the document.

        - `class BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `JsonValue type = "redacted"`

    - `class BetaManagedAgentsUserInterruptEventParams`

      Parameters for sending an interrupt to pause the agent.

      - `JsonValue type = "user.interrupt"`

      - `Optional<String> sessionThreadId`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `class BetaManagedAgentsUserToolConfirmationEventParams`

      Parameters for confirming or denying a tool execution request.

      - `JsonValue type = "user.tool_confirmation"`

      - `Result result`

        The confirmation result: 'allow' or 'deny'.

        - `ALLOW("allow")`

        - `DENY("deny")`

      - `String toolUseId`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

        minLength: 1, maxLength: 128

      - `Optional<String> denyMessage`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

    - `class BetaManagedAgentsUserCustomToolResultEventParams`

      Parameters for providing the result of a custom tool execution.

      - `JsonValue type = "user.custom_tool_result"`

      - `String customToolUseId`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

        minLength: 1, maxLength: 128

      - `Optional<List<Content>> content`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `JsonValue type = "search_result"`

          - `BetaManagedAgentsSearchResultCitations citations`

            Citation settings for this search result.

            - `boolean enabled`

              Whether citations are enabled for this search result.

          - `List<BetaManagedAgentsSearchResultContent> content`

            Array of text content blocks from the search result.

            - `JsonValue type = "text"`

            - `String text`

              The text content.

              minLength: 1

          - `String source`

            The URL source of the search result.

            minLength: 1

          - `String title`

            The title of the search result.

            minLength: 1

      - `Optional<Boolean> isError`

        Whether the tool execution resulted in an error.

    - `class BetaManagedAgentsUserDefineOutcomeEventParams`

      Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

      - `JsonValue type = "user.define_outcome"`

      - `String description`

        What the agent should produce. This is the task specification.

      - `Rubric rubric`

        How to grade the outcome. Text or file reference.

        - `class BetaManagedAgentsFileRubricParams`

          Rubric referenced by a file uploaded via the Files API.

          - `JsonValue type = "file"`

          - `String fileId`

            ID of the rubric file.

        - `class BetaManagedAgentsTextRubricParams`

          Rubric content provided inline as text.

          - `JsonValue type = "text"`

          - `String content`

            Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

            maxLength: 262144

      - `Optional<Integer> maxIterations`

        Eval→revision cycles before giving up. Default 3, max 20.

        format: int32

    - `class BetaManagedAgentsUserToolResultEventParams`

      Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `JsonValue type = "user.tool_result"`

      - `String toolUseId`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

        minLength: 1, maxLength: 128

      - `Optional<List<Content>> content`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `Optional<Boolean> isError`

        Whether the tool execution resulted in an error.

    - `class BetaManagedAgentsSystemMessageEventParams`

      Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

      - `JsonValue type = "system.message"`

      - `List<BetaManagedAgentsSystemContentBlock> content`

        System content blocks to append. Text-only.

        - `JsonValue type = "text"`

        - `String text`

          The text content.

          minLength: 1

## Returns

- `class BetaManagedAgentsSendSessionEvents`

  Events that were successfully sent to the session.

  - `Optional<List<Data>> data`

    Sent events

    - `class BetaManagedAgentsUserMessageEvent`

      A user message event in the session conversation.

      - `JsonValue type = "user.message"`

      - `String id`

        Unique identifier for this event.

      - `List<Content> content`

        Array of content blocks comprising the user message.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

          - `JsonValue type = "text"`

          - `String text`

            The text content.

            minLength: 1

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `JsonValue type = "image"`

          - `Source source`

            The source of the image data.

            - `class BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `JsonValue type = "base64"`

              - `String data`

                Base64-encoded image data.

                minLength: 1

              - `String mediaType`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `class BetaManagedAgentsUrlImageSource`

              Image referenced by URL.

              - `JsonValue type = "url"`

              - `String url`

                URL of the image to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `JsonValue type = "file"`

              - `String fileId`

                ID of a previously uploaded file.

                minLength: 1

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `JsonValue type = "document"`

          - `Source source`

            The source of the document data.

            - `class BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `JsonValue type = "base64"`

              - `String data`

                Base64-encoded document data.

                minLength: 1

              - `String mediaType`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `class BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `JsonValue type = "text"`

              - `String data`

                The plain text content.

                minLength: 1

              - `JsonValue mediaType = "text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `class BetaManagedAgentsUrlDocumentSource`

              Document referenced by URL.

              - `JsonValue type = "url"`

              - `String url`

                URL of the document to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `JsonValue type = "file"`

              - `String fileId`

                ID of a previously uploaded file.

                minLength: 1

          - `Optional<String> context`

            Additional context about the document for the model.

          - `Optional<String> title`

            The title of the document.

        - `class BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `JsonValue type = "redacted"`

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when the agent finished processing this message.

        format: date-time

    - `class BetaManagedAgentsUserInterruptEvent`

      An interrupt event that pauses agent execution and returns control to the user.

      - `JsonValue type = "user.interrupt"`

      - `String id`

        Unique identifier for this event.

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when the interrupt was processed.

        format: date-time

      - `Optional<String> sessionThreadId`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `class BetaManagedAgentsUserToolConfirmationEvent`

      A tool confirmation event that approves or denies a pending tool execution.

      - `JsonValue type = "user.tool_confirmation"`

      - `String id`

        Unique identifier for this event.

      - `Result result`

        The confirmation result: 'allow' or 'deny'.

        - `ALLOW("allow")`

        - `DENY("deny")`

      - `String toolUseId`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `Optional<String> denyMessage`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when the confirmation was processed.

        format: date-time

      - `Optional<String> sessionThreadId`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserCustomToolResultEvent`

      Event sent by the client providing the result of a custom tool execution.

      - `JsonValue type = "user.custom_tool_result"`

      - `String id`

        Unique identifier for this event.

      - `String customToolUseId`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `Optional<List<Content>> content`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `JsonValue type = "search_result"`

          - `BetaManagedAgentsSearchResultCitations citations`

            Citation settings for this search result.

            - `boolean enabled`

              Whether citations are enabled for this search result.

          - `List<BetaManagedAgentsSearchResultContent> content`

            Array of text content blocks from the search result.

            - `JsonValue type = "text"`

            - `String text`

              The text content.

              minLength: 1

          - `String source`

            The URL source of the search result.

            minLength: 1

          - `String title`

            The title of the search result.

            minLength: 1

      - `Optional<Boolean> isError`

        Whether the tool execution resulted in an error.

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when this result was processed.

        format: date-time

      - `Optional<String> sessionThreadId`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsUserDefineOutcomeEvent`

      Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

      - `JsonValue type = "user.define_outcome"`

      - `String id`

        Unique identifier for this event.

      - `String description`

        What the agent should produce. Copied from the input event.

      - `Optional<Integer> maxIterations`

        Evaluate-then-revise cycles before giving up. Default 3, max 20.

        format: int32

      - `String outcomeId`

        Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

      - `OffsetDateTime processedAt`

        Timestamp when the outcome was accepted.

        format: date-time

      - `Rubric rubric`

        How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

        - `class BetaManagedAgentsFileRubric`

          Rubric referenced by a file uploaded via the Files API.

          - `JsonValue type = "file"`

          - `String fileId`

            ID of the rubric file.

        - `class BetaManagedAgentsTextRubric`

          Rubric content provided inline as text.

          - `JsonValue type = "text"`

          - `String content`

            Rubric content. Plain text or markdown — the grader treats it as freeform text.

    - `class BetaManagedAgentsUserToolResultEvent`

      Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `JsonValue type = "user.tool_result"`

      - `String id`

        Unique identifier for this event.

      - `String toolUseId`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=java#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      - `Optional<List<Content>> content`

        The result content returned by the tool.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `class BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `Optional<Boolean> isError`

        Whether the tool execution resulted in an error.

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when this result was processed.

        format: date-time

      - `Optional<String> sessionThreadId`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `class BetaManagedAgentsSystemMessageEvent`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `JsonValue type = "system.message"`

      - `String id`

        Unique identifier for this event.

      - `List<BetaManagedAgentsSystemContentBlock> content`

        System content blocks. Text-only.

        - `JsonValue type = "text"`

        - `String text`

          The text content.

          minLength: 1

      - `Optional<OffsetDateTime> processedAt`

        Timestamp when this system message was processed.

        format: date-time

## Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsSendSessionEvents;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserMessageEventParams;
import com.anthropic.models.beta.sessions.events.EventSendParams;
import java.util.List;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        EventSendParams params = EventSendParams.builder()
            .sessionId("sesn_011CZkZAtmR3yMPDzynEDxu7")
            .addUserMessageEvent(List.of(BetaManagedAgentsUserMessageEventParams.Content.ofText("Where is my order #1234?")))
            .build();
        BetaManagedAgentsSendSessionEvents betaManagedAgentsSendSessionEvents = client.beta().sessions().events().send(params);
    }
}
```

### Response (200)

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

## Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsSendSessionEvents;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserMessageEventParams;
import com.anthropic.models.beta.sessions.events.EventSendParams;
import java.util.List;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        EventSendParams params = EventSendParams.builder()
            .sessionId("sesn_011CZkZAtmR3yMPDzynEDxu7")
            .addUserMessageEvent(List.of(BetaManagedAgentsUserMessageEventParams.Content.ofText("Where is my order #1234?")))
            .build();
        BetaManagedAgentsSendSessionEvents betaManagedAgentsSendSessionEvents = client.beta().sessions().events().send(params);
    }
}
```

## Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsSendSessionEvents;
import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserMessageEventParams;
import com.anthropic.models.beta.sessions.events.EventSendParams;
import java.util.List;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        EventSendParams params = EventSendParams.builder()
            .sessionId("sesn_011CZkZAtmR3yMPDzynEDxu7")
            .addUserMessageEvent(List.of(BetaManagedAgentsUserMessageEventParams.Content.ofText("Where is my order #1234?")))
            .build();
        BetaManagedAgentsSendSessionEvents betaManagedAgentsSendSessionEvents = client.beta().sessions().events().send(params);
    }
}
```
