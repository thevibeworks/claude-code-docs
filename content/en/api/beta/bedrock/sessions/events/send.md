---
title: Send Events (Amazon Bedrock)
url: https://platform.claude.com/docs/en/api/beta/bedrock/sessions/events/send
---

# Send Events (Amazon Bedrock)

**POST** `/anthropic/v1/sessions/{session_id}/events`

Sends events to the session. Unless it holds only `user.interrupt` events, the request starts the session's sandbox if none is running. In a session that has an `s3_mount` or `s3_object` resource, the request does not wait for the sandbox: if the sandbox does not start, the request still succeeds. In such a session, `session.error` events report a failed mount or copy, or a `working_directory` that cannot be created, and can report other causes. Messages the session accepted are kept if the sandbox does not start, so do not send them again. In a session with no S3 resource and no S3 skills folder, the request can wait for the sandbox and fail if it does not start.

## Path parameters

- `session_id: string`

  Session ID to send events to.

## Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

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

## Body parameters

- `events: array of BetaManagedAgentsBedrockEventParams`

  Events to send to the `session`, applied in order. Maximum 1000 events.

  - `BetaManagedAgentsBedrockUserMessageEventParams object`

    Parameters for sending a user message to the session.

    - `type: "user.message"`

    - `content: array of BetaManagedAgentsBedrockUserContentBlock`

      Array of content blocks for the user message.

      - `BetaManagedAgentsTextBlock object`

        Regular text content.

        - `type: "text"`

        - `text: string`

          The text content.

          minLength: 1

      - `BetaManagedAgentsBedrockImageBlock object`

        Image content, specified directly as base64 data. Amazon Bedrock does not take an image by URL or by file ID.

        - `type: "image"`

        - `source: BetaManagedAgentsBedrockImageSource`

          The source of the image data.

          - `BetaManagedAgentsBase64ImageSource object`

            Base64-encoded image data.

            - `type: "base64"`

            - `data: string`

              Base64-encoded image data.

              minLength: 1

            - `media_type: string`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

      - `BetaManagedAgentsBedrockDocumentBlock object`

        Document content, specified directly as base64 data or as text. Amazon Bedrock does not take a document by URL or by file ID. A base64 document must be a PDF.

        - `type: "document"`

        - `source: BetaManagedAgentsBedrockDocumentSource`

          The source of the document data.

          - `BetaManagedAgentsBase64DocumentSource object`

            Base64-encoded document data.

            - `type: "base64"`

            - `data: string`

              Base64-encoded document data.

              minLength: 1

            - `media_type: string`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `BetaManagedAgentsPlainTextDocumentSource object`

            Plain text document content.

            - `type: "text"`

            - `data: string`

              The plain text content.

              minLength: 1

            - `media_type: "text/plain"`

              MIME type of the text content. Must be "text/plain".

        - `context: optional string or null`

          Additional context about the document for the model.

        - `title: optional string or null`

          The title of the document.

  - `BetaManagedAgentsUserInterruptEventParams object`

    Parameters for sending an interrupt to pause the agent.

    - `type: "user.interrupt"`

    - `session_thread_id: optional string or null`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `BetaManagedAgentsUserToolConfirmationEventParams object`

    Parameters for confirming or denying a tool execution request.

    - `type: "user.tool_confirmation"`

    - `result: "allow" or "deny"`

      The confirmation result: 'allow' or 'deny'.

      - `"allow"`

      - `"deny"`

    - `tool_use_id: string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=http#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `deny_message: optional string or null`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

  - `BetaManagedAgentsUserCustomToolResultEventParams object`

    Parameters for providing the result of a custom tool execution.

    - `type: "user.custom_tool_result"`

    - `custom_tool_use_id: string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=http#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `content: optional array of BetaManagedAgentsTextBlock or BetaManagedAgentsImageBlock or BetaManagedAgentsDocumentBlock or BetaManagedAgentsSearchResultBlock`

      The result content returned by the tool.

      - `BetaManagedAgentsTextBlock object`

        Regular text content.

      - `BetaManagedAgentsImageBlock object`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: "image"`

        - `source: BetaManagedAgentsBase64ImageSource or BetaManagedAgentsURLImageSource or BetaManagedAgentsFileImageSource`

          The source of the image data.

          - `BetaManagedAgentsBase64ImageSource object`

            Base64-encoded image data.

          - `BetaManagedAgentsURLImageSource object`

            Image referenced by URL.

            - `type: "url"`

            - `url: string`

              URL of the image to fetch.

              minLength: 1

          - `BetaManagedAgentsFileImageSource object`

            Image referenced by file ID.

            - `type: "file"`

            - `file_id: string`

              ID of a previously uploaded file.

              minLength: 1

      - `BetaManagedAgentsDocumentBlock object`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: "document"`

        - `source: BetaManagedAgentsBase64DocumentSource or BetaManagedAgentsPlainTextDocumentSource or BetaManagedAgentsURLDocumentSource or BetaManagedAgentsFileDocumentSource`

          The source of the document data.

          - `BetaManagedAgentsBase64DocumentSource object`

            Base64-encoded document data.

          - `BetaManagedAgentsPlainTextDocumentSource object`

            Plain text document content.

          - `BetaManagedAgentsURLDocumentSource object`

            Document referenced by URL.

            - `type: "url"`

            - `url: string`

              URL of the document to fetch.

              minLength: 1

          - `BetaManagedAgentsFileDocumentSource object`

            Document referenced by file ID.

            - `type: "file"`

            - `file_id: string`

              ID of a previously uploaded file.

              minLength: 1

        - `context: optional string or null`

          Additional context about the document for the model.

        - `title: optional string or null`

          The title of the document.

      - `BetaManagedAgentsSearchResultBlock object`

        A block containing a web search result.

        - `type: "search_result"`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: boolean`

            Whether citations are enabled for this search result.

        - `content: array of BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `type: "text"`

          - `text: string`

            The text content.

            minLength: 1

        - `source: string`

          The URL source of the search result.

          minLength: 1

        - `title: string`

          The title of the search result.

          minLength: 1

    - `is_error: optional boolean or null`

      Whether the tool execution resulted in an error.

  - `BetaManagedAgentsSystemMessageEventParams object`

    Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

    - `type: "system.message"`

    - `content: array of BetaManagedAgentsSystemContentBlock`

      System content blocks to append. Text-only.

      - `type: "text"`

      - `text: string`

        The text content.

        minLength: 1

  - `BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams object`

    Parameters for answering an `agent.mcp_elicitation` event. Your application must send it while signed in as the person who created the session. Signing in at the link does not complete a consent: after it, the browser returns to your application, and your application reports that return on a route that AWS defines, with the credentials of whoever is signed in to your application in that browser.

    Send `accept` after that step, or in the other cases that `accept` lists. Amazon Bedrock can also send `accept` after that step, as the person. A second answer has no effect, so your application can always send its own. Send `decline` if the person says no, and `cancel` if the person leaves without choosing. An answer, an interrupt, an archive or a delete does not disable the link or take back a consent.

    The service applies only the first answer. A 200 response does not show that the service applied your answer. On a session that accepts events, a repeated answer gets a 200 response, and so does an answer after the call has ended. To find the applied answer, look in the session's event list, not a child thread's, for an event with this `mcp_elicitation_id`. If there is none, the elicitation still waits only if its id is in `stop_reason.event_ids` of the latest status event of a thread that is not `terminated`.

    A send-events request that holds this event can also hold other `user.mcp_elicitation_response` events and `user.interrupt` events, and fails with a 400 error if it holds any other type. Events apply in the order sent, so an `accept` followed by a `user.interrupt` that reaches the thread makes no tool call. If the service does not support MCP elicitation, a request that holds this event fails with a 400 error.

    - `type: "user.mcp_elicitation_response"`

    - `mcp_elicitation_id: string`

      The id of the `agent.mcp_elicitation` event to answer. 1-128 characters, starting with `sevt_`. An id that matches no such event in the session fails with a 400 error. When the error has details, `error.details.error_code` is `mcp_elicitation_not_found`.

      minLength: 1, maxLength: 128, pattern: ^sevt_

    - `response: BetaManagedAgentsBedrockMCPElicitationResponse`

      The answer, as an object with `type` set to `accept`, `decline` or `cancel`, for example `{"type": "accept"}`.

      - `BetaManagedAgentsBedrockMCPElicitationAccept object`

        Send this in any of three cases: your application has completed the consent (see the parameters of `user.mcp_elicitation_response`), the person has already given the same consent at a different link, or the person needs a new link. The service then makes the tool call again with the same input, and writes no second `agent.mcp_tool_use` event. If the tool is by then removed or disabled, or the `mcp_servers` entry of that name has changed, the service does not make the call, and the tool call ends with an error result. If the first call already changed something, that change can happen twice. `accept` does not show that the consent succeeded: only the MCP server knows that, and it can ask again with a new `agent.mcp_elicitation`.

        - `type: "accept"`

      - `BetaManagedAgentsBedrockMCPElicitationDecline object`

        The person said no. The tool call ends with an error result.

        - `type: "decline"`

      - `BetaManagedAgentsBedrockMCPElicitationCancel object`

        The person left without choosing. The tool call ends with an error result.

        - `type: "cancel"`

## Returns

- `BetaManagedAgentsSendBedrockSessionEvents object`

  Events that were successfully sent to the session.

  - `data: array of BetaManagedAgentsBedrockInputEvent`

    Sent events

    - `BetaManagedAgentsBedrockUserMessageEvent object`

      A user message event in the session conversation.

      - `type: "user.message"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `content: array of BetaManagedAgentsTextBlock or BetaManagedAgentsImageBlock or BetaManagedAgentsDocumentBlock or BetaManagedAgentsRedactedBlock`

        Array of content blocks comprising the user message.

        - `BetaManagedAgentsTextBlock object`

          Regular text content.

          - `type: "text"`

          - `text: string`

            The text content.

            minLength: 1

        - `BetaManagedAgentsImageBlock object`

          Image content specified directly as base64 data or as a reference via a URL.

          - `type: "image"`

          - `source: BetaManagedAgentsBase64ImageSource or BetaManagedAgentsURLImageSource or BetaManagedAgentsFileImageSource`

            The source of the image data.

            - `BetaManagedAgentsBase64ImageSource object`

              Base64-encoded image data.

              - `type: "base64"`

              - `data: string`

                Base64-encoded image data.

                minLength: 1

              - `media_type: string`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `BetaManagedAgentsURLImageSource object`

              Image referenced by URL.

              - `type: "url"`

              - `url: string`

                URL of the image to fetch.

                minLength: 1

            - `BetaManagedAgentsFileImageSource object`

              Image referenced by file ID.

              - `type: "file"`

              - `file_id: string`

                ID of a previously uploaded file.

                minLength: 1

        - `BetaManagedAgentsDocumentBlock object`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `type: "document"`

          - `source: BetaManagedAgentsBase64DocumentSource or BetaManagedAgentsPlainTextDocumentSource or BetaManagedAgentsURLDocumentSource or BetaManagedAgentsFileDocumentSource`

            The source of the document data.

            - `BetaManagedAgentsBase64DocumentSource object`

              Base64-encoded document data.

              - `type: "base64"`

              - `data: string`

                Base64-encoded document data.

                minLength: 1

              - `media_type: string`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `BetaManagedAgentsPlainTextDocumentSource object`

              Plain text document content.

              - `type: "text"`

              - `data: string`

                The plain text content.

                minLength: 1

              - `media_type: "text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `BetaManagedAgentsURLDocumentSource object`

              Document referenced by URL.

              - `type: "url"`

              - `url: string`

                URL of the document to fetch.

                minLength: 1

            - `BetaManagedAgentsFileDocumentSource object`

              Document referenced by file ID.

              - `type: "file"`

              - `file_id: string`

                ID of a previously uploaded file.

                minLength: 1

          - `context: optional string or null`

            Additional context about the document for the model.

          - `title: optional string or null`

            The title of the document.

        - `BetaManagedAgentsRedactedBlock object`

          Placeholder for content withheld by Anthropic model policy.

          - `type: "redacted"`

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

        - `BetaManagedAgentsPersonActor object`

          A person who signed in through an identity provider.

          - `type: "person_actor"`

          - `issuer: string`

            The person's identity provider.

            maxLength: 512

          - `subject: string`

            The person's subject at that identity provider.

            maxLength: 1024

        - `BetaManagedAgentsRoleActor object`

          An IAM role.

          - `type: "role_actor"`

          - `arn: string`

            The IAM role's ARN.

            maxLength: 768

          - `role_id: string`

            The IAM role's unique ID.

            maxLength: 128

      - `processed_at: optional string`

        Timestamp when the agent finished processing this message. Omitted while the event is queued.

        format: date-time

    - `BetaManagedAgentsBedrockUserInterruptEvent object`

      An interrupt event that pauses agent execution and returns control to the user.

      - `type: "user.interrupt"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

      - `processed_at: optional string`

        Timestamp when the interrupt was processed. Omitted while the event is queued.

        format: date-time

      - `session_thread_id: optional string`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsBedrockUserToolConfirmationEvent object`

      A tool confirmation event that approves or denies a pending tool execution.

      - `type: "user.tool_confirmation"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `result: "allow" or "deny"`

        The confirmation result: 'allow' or 'deny'.

        - `"allow"`

        - `"deny"`

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

      - `tool_use_id: string`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` event's `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

        pattern: ^(sevt_|toolu_)[A-Za-z0-9_-]+$

      - `deny_message: optional string`

        Message providing context for a 'deny' decision.

      - `processed_at: optional string`

        Timestamp when the confirmation was processed. Omitted while the event is queued.

        format: date-time

      - `session_thread_id: optional string`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsBedrockUserCustomToolResultEvent object`

      Event sent by the client providing the result of a custom tool execution.

      - `type: "user.custom_tool_result"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `custom_tool_use_id: string`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` event's `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

      - `content: optional array of BetaManagedAgentsTextBlock or BetaManagedAgentsImageBlock or BetaManagedAgentsDocumentBlock or BetaManagedAgentsSearchResultBlock`

        The result content returned by the tool.

        - `BetaManagedAgentsTextBlock object`

          Regular text content.

        - `BetaManagedAgentsImageBlock object`

          Image content specified directly as base64 data or as a reference via a URL.

        - `BetaManagedAgentsDocumentBlock object`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `BetaManagedAgentsSearchResultBlock object`

          A block containing a web search result.

          - `type: "search_result"`

          - `citations: BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `enabled: boolean`

              Whether citations are enabled for this search result.

          - `content: array of BetaManagedAgentsSearchResultContent`

            Array of text content blocks from the search result.

            - `type: "text"`

            - `text: string`

              The text content.

              minLength: 1

          - `source: string`

            The URL source of the search result.

            minLength: 1

          - `title: string`

            The title of the search result.

            minLength: 1

      - `is_error: optional boolean`

        Whether the tool execution resulted in an error.

      - `processed_at: optional string`

        Timestamp when this result was processed. Omitted while the event is queued.

        format: date-time

      - `session_thread_id: optional string`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsBedrockSystemMessageEvent object`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `type: "system.message"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `content: array of BetaManagedAgentsSystemContentBlock`

        System content blocks. Text-only.

        - `type: "text"`

        - `text: string`

          The text content.

          minLength: 1

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

      - `processed_at: optional string`

        Timestamp when this system message was processed. Omitted while the event is queued.

        format: date-time

    - `BetaManagedAgentsBedrockUserMCPElicitationResponseEvent object`

      An answer to an `agent.mcp_elicitation`, as the service returns it. The event list holds only the answer that the service applied. The response to your send-events request holds this event for every answer, even for an answer that the service did not apply.

      - `type: "user.mcp_elicitation_response"`

      - `id: string`

        Unique identifier for this event.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `mcp_elicitation_id: string`

        The id of the `agent.mcp_elicitation` event that this answers.

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `processed_at: string or null`

        Timestamp when the service applied the answer. Null until then, so it is always null in the response to your send-events request.

        format: date-time

      - `response: BetaManagedAgentsBedrockMCPElicitationResponse`

        The answer. More types can be added: if you read a type that you do not recognize, treat the elicitation as answered.

        - `BetaManagedAgentsBedrockMCPElicitationAccept object`

          Send this in any of three cases: your application has completed the consent (see the parameters of `user.mcp_elicitation_response`), the person has already given the same consent at a different link, or the person needs a new link. The service then makes the tool call again with the same input, and writes no second `agent.mcp_tool_use` event. If the tool is by then removed or disabled, or the `mcp_servers` entry of that name has changed, the service does not make the call, and the tool call ends with an error result. If the first call already changed something, that change can happen twice. `accept` does not show that the consent succeeded: only the MCP server knows that, and it can ask again with a new `agent.mcp_elicitation`.

          - `type: "accept"`

        - `BetaManagedAgentsBedrockMCPElicitationDecline object`

          The person said no. The tool call ends with an error result.

          - `type: "decline"`

        - `BetaManagedAgentsBedrockMCPElicitationCancel object`

          The person left without choosing. The tool call ends with an error result.

          - `type: "cancel"`

      - `sent_by: BetaManagedAgentsCallerIdentity or null`

        The caller that sent this event. Null when no sender was recorded.

      - `session_thread_id: string or null`

        The id of the child thread that waited. Null if the primary thread made the call. It can also be null in the response to your send-events request, for an answer that the service did not apply. This event is in the primary thread's stream.

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

## Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/sessions/$SESSION_ID/events \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -d '{
          "events": [
            {
              "content": [
                {
                  "text": "Summarize claim 2291.",
                  "type": "text"
                }
              ],
              "type": "user.message"
            }
          ]
        }'
```

### Response (200)

```json
{
  "data": [
    {
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Summarize claim 2291.",
          "type": "text"
        }
      ],
      "sent_by": {
        "arn": "arn:aws:iam::111122223333:role/ExampleRole",
        "role_id": "AROAEXAMPLEID",
        "type": "role_actor"
      },
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    }
  ]
}
```
