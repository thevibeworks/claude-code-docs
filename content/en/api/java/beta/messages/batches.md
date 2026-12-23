---
title: Batches
url: https://platform.claude.com/docs/en/api/java/beta/messages/batches
---

# Batches

## Create a Message Batch

`BetaMessageBatch beta().messages().batches().create(params, requestOptions = RequestOptions.none())`

**POST** `/v1/messages/batches`

Send a batch of Message creation requests.

The Message Batches API can be used to process multiple Messages API requests at once. Once a Message Batch is created, it begins processing immediately. Batches can take up to 24 hours to complete.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchCreateParams params`

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

  - `Optional<String> userProfileId` (header parameter)

    The user profile ID to attribute the requests in this batch to. Use when acting on behalf of a party other than your organization. Applies to every request in the batch; an individual request whose `user_profile_id` body field conflicts with this header is errored.

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

  - `List<Request> requests`

    List of requests for prompt completion. Each is an individual request to create a Message.

    minItems: 1, maxItems: 100000

    - `String customId`

      Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

      Must be unique for each request within the Message Batch.

      minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]{1,64}$

    - `Params params`

      Messages API creation parameters for the individual request.

      See the [Messages API reference](https://platform.claude.com/docs/en/api/messages?sdk_languages=java) for full documentation on available parameters.

      - `long maxTokens`

        The maximum number of tokens to generate before stopping.

        Note that our models may stop _before_ reaching this maximum. The limit applies to each call to the requested model. A request that uses server tools can call the model more than once, so `usage.output_tokens` can exceed `max_tokens`.

        Set to `0` to populate the [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java#pre-warming-the-cache) without generating a response.

        Different models have different maximum values for this parameter.  See [models](https://platform.claude.com/docs/en/about-claude/models/overview?sdk_languages=java) for details.

        minimum: 0

      - `List<BetaMessageParam> messages`

        Input messages.

        Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

        Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

        If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=java#prefill-not-supported).

        Example with a single `user` message:

        ```json
        [{"role": "user", "content": "Hello, Claude"}]
        ```

        Example with multiple conversational turns:

        ```json
        [
          {"role": "user", "content": "Hello there."},
          {"role": "assistant", "content": "Hi, I'm Claude. How can I help you?"},
          {"role": "user", "content": "Can you explain LLMs in plain English?"},
        ]
        ```

        Example with a partially-filled response from Claude, for models that support prefill:

        ```json
        [
          {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
          {"role": "assistant", "content": "The best answer is ("},
        ]
        ```

        Each input message `content` may be either a single `string` or an array of content blocks, where each block has a specific `type`. Using a `string` for `content` is shorthand for an array of one content block of type `"text"`. The following input messages are equivalent:

        ```json
        {"role": "user", "content": "Hello, Claude"}
        ```

        ```json
        {"role": "user", "content": [{"type": "text", "text": "Hello, Claude"}]}
        ```

        See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=java).

        Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=java#give-claude-a-role), you can use the top-level `system` parameter.

        There is a limit of 100,000 messages in a single request.

        - `class BetaUserMessageParam`

          - `BetaMessageContentParam content`

            - `String`

            - `List<BetaContentBlockParam>`

              - `class BetaTextBlockParam`

                - `JsonValue type = "text"`

                - `String text`

                  minLength: 1

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                  - `JsonValue type = "ephemeral"`

                  - `Optional<Ttl> ttl`

                    The time-to-live for the cache control breakpoint.

                    This may be one the following values:

                    - `5m`: 5 minutes
                    - `1h`: 1 hour

                    Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                    - `TTL_5M("5m")`

                    - `TTL_1H("1h")`

                - `Optional<List<BetaTextCitationParam>> citations`

                  - `class BetaCitationCharLocationParam`

                    - `JsonValue type = "char_location"`

                    - `String citedText`

                    - `long documentIndex`

                      minimum: 0

                    - `Optional<String> documentTitle`

                      minLength: 1, maxLength: 500

                    - `long endCharIndex`

                    - `long startCharIndex`

                      minimum: 0

                  - `class BetaCitationPageLocationParam`

                    - `JsonValue type = "page_location"`

                    - `String citedText`

                    - `long documentIndex`

                      minimum: 0

                    - `Optional<String> documentTitle`

                      minLength: 1, maxLength: 500

                    - `long endPageNumber`

                    - `long startPageNumber`

                      minimum: 1

                  - `class BetaCitationContentBlockLocationParam`

                    - `JsonValue type = "content_block_location"`

                    - `String citedText`

                      The full text of the cited block range, concatenated.

                      Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                    - `long documentIndex`

                      minimum: 0

                    - `Optional<String> documentTitle`

                      minLength: 1, maxLength: 500

                    - `long endBlockIndex`

                      Exclusive 0-based end index of the cited block range in the source's `content` array.

                      Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                    - `long startBlockIndex`

                      0-based index of the first cited block in the source's `content` array.

                      minimum: 0

                  - `class BetaCitationWebSearchResultLocationParam`

                    - `JsonValue type = "web_search_result_location"`

                    - `String citedText`

                    - `String encryptedIndex`

                    - `Optional<String> title`

                      minLength: 1, maxLength: 512

                    - `String url`

                      minLength: 1

                  - `class BetaCitationSearchResultLocationParam`

                    - `JsonValue type = "search_result_location"`

                    - `String citedText`

                      The full text of the cited block range, concatenated.

                      Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                    - `long endBlockIndex`

                      Exclusive 0-based end index of the cited block range in the source's `content` array.

                      Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                    - `long searchResultIndex`

                      0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                      Counted separately from `document_index`; server-side web search results are not included in this count.

                      minimum: 0

                    - `String source`

                    - `long startBlockIndex`

                      0-based index of the first cited block in the source's `content` array.

                      minimum: 0

                    - `Optional<String> title`

              - `class BetaImageBlockParam`

                - `JsonValue type = "image"`

                - `Source source`

                  - `class BetaBase64ImageSource`

                    - `JsonValue type = "base64"`

                    - `String data`

                      format: byte

                    - `MediaType mediaType`

                      - `IMAGE_JPEG("image/jpeg")`

                      - `IMAGE_PNG("image/png")`

                      - `IMAGE_GIF("image/gif")`

                      - `IMAGE_WEBP("image/webp")`

                  - `class BetaUrlImageSource`

                    - `JsonValue type = "url"`

                    - `String url`

                  - `class BetaFileImageSource`

                    - `JsonValue type = "file"`

                    - `String fileId`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<BetaImageTransformationsParam> transformations`

                  Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

                  - `Optional<OversizedImage> oversizedImage`

                    What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

                    - `DOWNSIZE("downsize")`

                    - `ERROR("error")`

              - `class BetaRequestDocumentBlock`

                - `JsonValue type = "document"`

                - `Source source`

                  - `class BetaBase64PdfSource`

                    - `JsonValue type = "base64"`

                    - `String data`

                      format: byte

                    - `JsonValue mediaType = "application/pdf"`

                  - `class BetaPlainTextSource`

                    - `JsonValue type = "text"`

                    - `String data`

                    - `JsonValue mediaType = "text/plain"`

                  - `class BetaContentBlockSource`

                    - `JsonValue type = "content"`

                    - `Content content`

                      - `String`

                      - `List<BetaContentBlockSourceContent>`

                        - `class BetaTextBlockParam`

                        - `class BetaImageBlockParam`

                  - `class BetaUrlPdfSource`

                    - `JsonValue type = "url"`

                    - `String url`

                  - `class BetaFileDocumentSource`

                    - `JsonValue type = "file"`

                    - `String fileId`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<BetaCitationsConfigParam> citations`

                  - `Optional<Boolean> enabled`

                - `Optional<String> context`

                  minLength: 1

                - `Optional<String> title`

                  minLength: 1, maxLength: 500

              - `class BetaSearchResultBlockParam`

                - `JsonValue type = "search_result"`

                - `List<BetaTextBlockParam> content`

                  - `JsonValue type = "text"`

                  - `String text`

                    minLength: 1

                  - `Optional<BetaCacheControlEphemeral> cacheControl`

                    Create a cache control breakpoint at this content block.

                  - `Optional<List<BetaTextCitationParam>> citations`

                - `String source`

                - `String title`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<BetaCitationsConfigParam> citations`

              - `class BetaThinkingBlockParam`

                - `JsonValue type = "thinking"`

                - `String signature`

                  The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

                  Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

                - `String thinking`

                  The `thinking` text of this block as returned by the API.

              - `class BetaRedactedThinkingBlockParam`

                - `JsonValue type = "redacted_thinking"`

                - `String data`

                  The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

              - `class BetaToolUseBlockParam`

                - `JsonValue type = "tool_use"`

                - `String id`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `Input input`

                - `String name`

                  minLength: 1, maxLength: 200

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Caller> caller`

                  - `class BetaDirectCaller`

                    Tool invocation directly from the model.

                    - `JsonValue type = "direct"`

                  - `class BetaServerToolCaller`

                    Tool invocation generated by a server-side tool.

                    - `JsonValue type = "code_execution_20250825"`

                    - `String toolId`

                      pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                  - `class BetaServerToolCaller20260120`

                    - `JsonValue type = "code_execution_20260120"`

                    - `String toolId`

                      pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<String> toolsetName`

                  For a toolset member tool_use, the toolset family this member belongs to.

                  minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

              - `class BetaToolResultBlockParam`

                - `JsonValue type = "tool_result"`

                - `String toolUseId`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Content> content`

                  - `String`

                  - `List<Block>`

                    - `class BetaTextBlockParam`

                    - `class BetaImageBlockParam`

                    - `class BetaSearchResultBlockParam`

                    - `class BetaRequestDocumentBlock`

                    - `class BetaToolReferenceBlockParam`

                      Tool reference block that can be included in tool_result content.

                      - `JsonValue type = "tool_reference"`

                      - `String toolName`

                        minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                    - `class BetaBrowserStateBlockParam`

                      The caller's browser state after a browser toolset member call —
                      the full inventory of open tabs, which tab is active, and any side
                      effects (tabs opened, download state changes) the call produced.

                      At most one per `tool_result`, only on a non-error result answering a
                      browser toolset member `tool_use`. The server renders the
                      model-visible text from it; the model never sees the raw fields.

                      - `JsonValue type = "browser_state"`

                      - `List<BetaBrowserStateTabEntry> tabs`

                        All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                        maxItems: 100

                        - `String tabId`

                          The caller-assigned identifier for this tab, unique within the inventory.

                          minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `String title`

                          The title of the page the tab is showing. May be empty.

                          maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `String url`

                          The URL of the page the tab is showing. May be empty.

                          maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `Optional<Boolean> active`

                          Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<List<BetaBrowserStateChange>> stateChanges`

                        Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                        minItems: 1, maxItems: 200

                        - `class BetaBrowserStateChangeTabOpened`

                          A tab this call's execution opened that remains open at its end —
                          the creation delta of the `tabs` inventory, not an event log.

                          Carries only the `tab_id`; the tab's `title` and `url` live on its
                          `tabs` entry, which must include the same `tab_id`. A tab opened
                          during a failed call gets no deferred `tab_opened`; it simply appears
                          in the next result's `tabs` inventory.

                          - `JsonValue type = "tab_opened"`

                          - `String tabId`

                            The `tab_id` of the opened tab, present in `tabs`.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `class BetaBrowserStateChangeDownloadStarted`

                          A file download that started during this call.

                          - `JsonValue type = "download_started"`

                          - `String downloadId`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `String url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `class BetaBrowserStateChangeDownloadCompleted`

                          A file download that finished during this call, reported with the
                          same `download_id` as its `download_started` — or without a prior
                          `download_started`, when the download finished during the call that
                          started it (at most one state change per `download_id` per result).

                          - `JsonValue type = "download_completed"`

                          - `String downloadId`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `String url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `Optional<String> path`

                            Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `Optional<Long> sizeBytes`

                            The completed download's size.

                            minimum: 0

                        - `class BetaBrowserStateChangeDownloadFailed`

                          A file download that failed — or was cancelled — during this call.

                          - `JsonValue type = "download_failed"`

                          - `String downloadId`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `String url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `Optional<String> error`

                            The failure or cancellation detail, when known.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                - `Optional<Boolean> isError`

                - `Optional<Status> status`

                  The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

                  - `RUNNING("running")`

                  - `COMPLETED("completed")`

                  - `FAILED("failed")`

                - `Optional<String> toolsetName`

                  For a toolset member tool_result, the toolset family of the paired tool_use.

                  minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

              - `class BetaServerToolUseBlockParam`

                - `JsonValue type = "server_tool_use"`

                - `String id`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Input input`

                - `Name name`

                  - `ADVISOR("advisor")`

                  - `WEB_SEARCH("web_search")`

                  - `WEB_FETCH("web_fetch")`

                  - `CODE_EXECUTION("code_execution")`

                  - `BASH_CODE_EXECUTION("bash_code_execution")`

                  - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

                  - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                  - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Caller> caller`

                  - `class BetaDirectCaller`

                    Tool invocation directly from the model.

                  - `class BetaServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class BetaServerToolCaller20260120`

              - `class BetaWebSearchToolResultBlockParam`

                - `JsonValue type = "web_search_tool_result"`

                - `BetaWebSearchToolResultBlockParamContent content`

                  - `List<BetaWebSearchResultBlockParam>`

                    - `JsonValue type = "web_search_result"`

                    - `String encryptedContent`

                    - `String title`

                    - `String url`

                    - `Optional<String> pageAge`

                  - `class BetaWebSearchToolRequestError`

                    - `JsonValue type = "web_search_tool_result_error"`

                    - `BetaWebSearchToolResultErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `UNAVAILABLE("unavailable")`

                      - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `QUERY_TOO_LONG("query_too_long")`

                      - `REQUEST_TOO_LARGE("request_too_large")`

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Caller> caller`

                  - `class BetaDirectCaller`

                    Tool invocation directly from the model.

                  - `class BetaServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class BetaServerToolCaller20260120`

              - `class BetaWebFetchToolResultBlockParam`

                - `JsonValue type = "web_fetch_tool_result"`

                - `Content content`

                  - `class BetaWebFetchToolResultErrorBlockParam`

                    - `JsonValue type = "web_fetch_tool_result_error"`

                    - `BetaWebFetchToolResultErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `URL_TOO_LONG("url_too_long")`

                      - `URL_NOT_ALLOWED("url_not_allowed")`

                      - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

                      - `URL_NOT_ACCESSIBLE("url_not_accessible")`

                      - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                      - `UNAVAILABLE("unavailable")`

                      - `CONTENT_TOO_LARGE("content_too_large")`

                  - `class BetaWebFetchBlockParam`

                    - `JsonValue type = "web_fetch_result"`

                    - `BetaRequestDocumentBlock content`

                    - `String url`

                      Fetched content URL

                    - `Optional<String> retrievedAt`

                      ISO 8601 timestamp when the content was retrieved

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Caller> caller`

                  - `class BetaDirectCaller`

                    Tool invocation directly from the model.

                  - `class BetaServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class BetaServerToolCaller20260120`

              - `class BetaAdvisorToolResultBlockParam`

                - `JsonValue type = "advisor_tool_result"`

                - `Content content`

                  - `class BetaAdvisorToolResultErrorParam`

                    - `JsonValue type = "advisor_tool_result_error"`

                    - `ErrorCode errorCode`

                      - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                      - `PROMPT_TOO_LONG("prompt_too_long")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `OVERLOADED("overloaded")`

                      - `UNAVAILABLE("unavailable")`

                      - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                      - `MODEL_NOT_FOUND("model_not_found")`

                  - `class BetaAdvisorResultBlockParam`

                    - `JsonValue type = "advisor_result"`

                    - `String text`

                    - `Optional<String> stopReason`

                  - `class BetaAdvisorRedactedResultBlockParam`

                    - `JsonValue type = "advisor_redacted_result"`

                    - `String encryptedContent`

                      Opaque blob produced by a prior response; must be round-tripped verbatim.

                    - `Optional<String> stopReason`

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaCodeExecutionToolResultBlockParam`

                - `JsonValue type = "code_execution_tool_result"`

                - `BetaCodeExecutionToolResultBlockParamContent content`

                  - `class BetaCodeExecutionToolResultErrorParam`

                    - `JsonValue type = "code_execution_tool_result_error"`

                    - `BetaCodeExecutionToolResultErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `UNAVAILABLE("unavailable")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `class BetaCodeExecutionResultBlockParam`

                    - `JsonValue type = "code_execution_result"`

                    - `List<BetaCodeExecutionOutputBlockParam> content`

                      - `JsonValue type = "code_execution_output"`

                      - `String fileId`

                    - `long returnCode`

                    - `String stderr`

                    - `String stdout`

                  - `class BetaEncryptedCodeExecutionResultBlockParam`

                    The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

                    - `JsonValue type = "encrypted_code_execution_result"`

                    - `List<BetaCodeExecutionOutputBlockParam> content`

                      - `JsonValue type = "code_execution_output"`

                      - `String fileId`

                    - `String encryptedStdout`

                    - `long returnCode`

                    - `String stderr`

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaBashCodeExecutionToolResultBlockParam`

                - `JsonValue type = "bash_code_execution_tool_result"`

                - `Content content`

                  - `class BetaBashCodeExecutionToolResultErrorParam`

                    - `JsonValue type = "bash_code_execution_tool_result_error"`

                    - `ErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `UNAVAILABLE("unavailable")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                      - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

                  - `class BetaBashCodeExecutionResultBlockParam`

                    - `JsonValue type = "bash_code_execution_result"`

                    - `List<BetaBashCodeExecutionOutputBlockParam> content`

                      - `JsonValue type = "bash_code_execution_output"`

                      - `String fileId`

                    - `long returnCode`

                    - `String stderr`

                    - `String stdout`

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaTextEditorCodeExecutionToolResultBlockParam`

                - `JsonValue type = "text_editor_code_execution_tool_result"`

                - `Content content`

                  - `class BetaTextEditorCodeExecutionToolResultErrorParam`

                    - `JsonValue type = "text_editor_code_execution_tool_result_error"`

                    - `ErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `UNAVAILABLE("unavailable")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                      - `FILE_NOT_FOUND("file_not_found")`

                    - `Optional<String> errorMessage`

                  - `class BetaTextEditorCodeExecutionViewResultBlockParam`

                    - `JsonValue type = "text_editor_code_execution_view_result"`

                    - `String content`

                    - `FileType fileType`

                      - `TEXT("text")`

                      - `IMAGE("image")`

                      - `PDF("pdf")`

                    - `Optional<Long> numLines`

                    - `Optional<Long> startLine`

                    - `Optional<Long> totalLines`

                  - `class BetaTextEditorCodeExecutionCreateResultBlockParam`

                    - `JsonValue type = "text_editor_code_execution_create_result"`

                    - `boolean isFileUpdate`

                  - `class BetaTextEditorCodeExecutionStrReplaceResultBlockParam`

                    - `JsonValue type = "text_editor_code_execution_str_replace_result"`

                    - `Optional<List<String>> lines`

                    - `Optional<Long> newLines`

                    - `Optional<Long> newStart`

                    - `Optional<Long> oldLines`

                    - `Optional<Long> oldStart`

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaToolSearchToolResultBlockParam`

                - `JsonValue type = "tool_search_tool_result"`

                - `Content content`

                  - `class BetaToolSearchToolResultErrorParam`

                    - `JsonValue type = "tool_search_tool_result_error"`

                    - `ErrorCode errorCode`

                      - `INVALID_TOOL_INPUT("invalid_tool_input")`

                      - `UNAVAILABLE("unavailable")`

                      - `TOO_MANY_REQUESTS("too_many_requests")`

                      - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                    - `Optional<String> errorMessage`

                  - `class BetaToolSearchToolSearchResultBlockParam`

                    - `JsonValue type = "tool_search_tool_search_result"`

                    - `List<BetaToolReferenceBlockParam> toolReferences`

                      - `JsonValue type = "tool_reference"`

                      - `String toolName`

                        minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                - `String toolUseId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaMcpToolUseBlockParam`

                - `JsonValue type = "mcp_tool_use"`

                - `String id`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `Input input`

                - `String name`

                - `String serverName`

                  The name of the MCP server

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaRequestMcpToolResultBlockParam`

                - `JsonValue type = "mcp_tool_result"`

                - `String toolUseId`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<Content> content`

                  - `String`

                  - `List<BetaMcpToolResultContentParam>`

                    - `class BetaTextBlockParam`

                    - `class BetaMcpToolResultImageBlockParam`

                      An image from an MCP tool's result, sent back from an earlier response.

                      - `JsonValue type = "image"`

                      - `Source source`

                        The image's media type and base64 data.

                        - `class BetaBase64ImageSource`

                      - `Optional<BetaImageTransformationsParam> transformations`

                        Configures the transformations the server applies to this image before the model observes it.

                - `Optional<Boolean> isError`

              - `class BetaContainerUploadBlockParam`

                A content block that represents a file to be uploaded to the container
                Files uploaded via this block will be available in the container's input directory.

                - `JsonValue type = "container_upload"`

                - `String fileId`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BetaCompactionBlockParam`

                A compaction block containing summary of previous context.

                Users should round-trip these blocks from responses to subsequent requests
                to maintain context across compaction boundaries.

                When content is None, the block represents a failed compaction. The server
                treats these as no-ops. Empty string content is not allowed.

                - `JsonValue type = "compaction"`

                - `Optional<BetaCacheControlEphemeral> cacheControl`

                  Create a cache control breakpoint at this content block.

                - `Optional<String> content`

                  Summary of previously compacted content, or null if compaction failed

                - `Optional<String> encryptedContent`

                  Opaque metadata from prior compaction, to be round-tripped verbatim

                - `Optional<String> signature`

                  The block's signature as returned, to be sent back verbatim

                - `Optional<List<ToolChange>> toolChanges`

                  The tool changes of the compacted range, as the server returned them on this block: the `tool_addition` and `tool_removal` entries that take the request's `tools` to the tool set in effect at the end of the range. Send them back unchanged with the block.

                  - `class BetaRequestToolAdditionBlock`

                    Mid-conversation directive to make a tool available.

                    `tool` is a reference to a tool (or MCP toolset) declared in the
                    request's `tools`. Under the `inline-tools-2026-09-15` beta it may
                    instead be a reference to a tool defined earlier in `messages`, or a
                    `tool_definition` object that carries an inline tool definition in
                    `definition` (the same object a `tools` entry holds). An `mcp_toolset`
                    definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
                    offered to the model from this point in the conversation onward.

                    - `JsonValue type = "tool_addition"`

                    - `Tool tool`

                      - `class BetaToolChangeToolReference`

                        Reference to a single tool, by the name the model uses to call it: a
                        tool declared in `tools` or defined by an earlier `tool_addition`
                        block. Does not accept the composed `{server}_{name}` form the server
                        assigns to MCP-resolved tools; use `mcp_tool_reference` or
                        `mcp_toolset_reference` for those.

                        - `JsonValue type = "tool_reference"`

                        - `String name`

                          pattern: ^[a-zA-Z0-9_-]{1,128}$

                      - `class BetaToolChangeMcpToolReference`

                        Reference to a single MCP tool by its server and remote name; the
                        same `server_name`/`name` pair `mcp_tool_use` carries.

                        - `JsonValue type = "mcp_tool_reference"`

                        - `String name`

                        - `String serverName`

                      - `class BetaToolChangeMcpToolsetReference`

                        Reference to every tool in the named MCP server's toolset.

                        - `JsonValue type = "mcp_toolset_reference"`

                        - `String serverName`

                      - `class BetaToolChangeToolDefinitionParam`

                        A tool defined by value: `definition` is a `tools` entry (any kind
                        `tools` accepts, an MCP toolset included). An `mcp_toolset` given here
                        also requires `mcp-client-2026-09-15` or a later MCP beta.

                        - `JsonValue type = "tool_definition"`

                        - `BetaToolUnion definition`

                          - `class BetaTool`

                            - `Optional<Type> type`

                            - `InputSchema inputSchema`

                              [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                              This defines the shape of the `input` that your tool accepts and that the model will produce.

                              - `JsonValue type = "object"`

                              - `Optional<Properties> properties`

                              - `Optional<List<String>> required`

                            - `String name`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                              minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<String> description`

                              Description of what this tool does.

                              Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                            - `Optional<Boolean> eagerInputStreaming`

                              Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolBash20241022`

                            - `JsonValue type = "bash_20241022"`

                            - `JsonValue name = "bash"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolBash20250124`

                            - `JsonValue type = "bash_20250124"`

                            - `JsonValue name = "bash"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaCodeExecutionTool20250522`

                            - `JsonValue type = "code_execution_20250522"`

                            - `JsonValue name = "code_execution"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaCodeExecutionTool20250825`

                            - `JsonValue type = "code_execution_20250825"`

                            - `JsonValue name = "code_execution"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaCodeExecutionTool20260120`

                            A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                            REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                            See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

                            - `JsonValue type = "code_execution_20260120"`

                            - `JsonValue name = "code_execution"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaCodeExecutionTool20260521`

                            Code execution tool with REPL state persistence.

                            - `JsonValue type = "code_execution_20260521"`

                            - `JsonValue name = "code_execution"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaBrowserToolset20260801`

                            The browser toolset: a single `tools[]` entry (carrying no
                            `name`) that declares the browser tool family. The model is served
                            the family's tool with any members disabled via `configs` removed
                            from its schema.

                            - `JsonValue type = "browser_toolset_20260801"`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaBrowserToolsetConfigs> configs`

                              Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                              - `Optional<BetaBrowserTypeConfig> type`

                                `type`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserCloseTabConfig> closeTab`

                                `close_tab`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserDoubleClickConfig> doubleClick`

                                `double_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserFileUploadConfig> fileUpload`

                                `file_upload`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserFindConfig> find`

                                `find`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserFormInputConfig> formInput`

                                `form_input`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserGetPageTextConfig> getPageText`

                                `get_page_text`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserHoldKeyConfig> holdKey`

                                `hold_key`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserHoverConfig> hover`

                                `hover`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserJavascriptExecConfig> javascriptExec`

                                `javascript_exec`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserKeyConfig> key`

                                `key`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserLeftClickConfig> leftClick`

                                `left_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserLeftClickDragConfig> leftClickDrag`

                                `left_click_drag`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserLeftMouseDownConfig> leftMouseDown`

                                `left_mouse_down`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserLeftMouseUpConfig> leftMouseUp`

                                `left_mouse_up`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserListTabsConfig> listTabs`

                                `list_tabs`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserMiddleClickConfig> middleClick`

                                `middle_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserMouseMoveConfig> mouseMove`

                                `mouse_move`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserNavigateConfig> navigate`

                                `navigate`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserNewTabConfig> newTab`

                                `new_tab`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserReadConsoleConfig> readConsole`

                                `read_console`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserReadNetworkConfig> readNetwork`

                                `read_network`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserReadPageConfig> readPage`

                                `read_page`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserRightClickConfig> rightClick`

                                `right_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserScreenshotConfig> screenshot`

                                `screenshot`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserScrollConfig> scroll`

                                `scroll`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserScrollToConfig> scrollTo`

                                `scroll_to`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserSwitchTabConfig> switchTab`

                                `switch_tab`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserTripleClickConfig> tripleClick`

                                `triple_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserWaitConfig> wait`

                                `wait`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaBrowserZoomConfig> zoom`

                                `zoom`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `class BetaToolComputerUse20241022`

                            - `JsonValue type = "computer_20241022"`

                            - `long displayHeightPx`

                              The height of the display in pixels.

                              minimum: 1

                            - `long displayWidthPx`

                              The width of the display in pixels.

                              minimum: 1

                            - `JsonValue name = "computer"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> displayNumber`

                              The X11 display number (e.g. 0, 1) for the display.

                              minimum: 0

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaMemoryTool20250818`

                            - `JsonValue type = "memory_20250818"`

                            - `JsonValue name = "memory"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolComputerUse20250124`

                            - `JsonValue type = "computer_20250124"`

                            - `long displayHeightPx`

                              The height of the display in pixels.

                              minimum: 1

                            - `long displayWidthPx`

                              The width of the display in pixels.

                              minimum: 1

                            - `JsonValue name = "computer"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> displayNumber`

                              The X11 display number (e.g. 0, 1) for the display.

                              minimum: 0

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolTextEditor20241022`

                            - `JsonValue type = "text_editor_20241022"`

                            - `JsonValue name = "str_replace_editor"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolComputerUse20251124`

                            - `JsonValue type = "computer_20251124"`

                            - `long displayHeightPx`

                              The height of the display in pixels.

                              minimum: 1

                            - `long displayWidthPx`

                              The width of the display in pixels.

                              minimum: 1

                            - `JsonValue name = "computer"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> displayNumber`

                              The X11 display number (e.g. 0, 1) for the display.

                              minimum: 0

                            - `Optional<Boolean> enableZoom`

                              Whether to enable an action to take a zoomed-in screenshot of the screen.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaComputerToolset20260801`

                            The computer toolset: a single `tools[]` entry (carrying no
                            `name`) that declares the computer tool family. The model is
                            served the family's tool with any members disabled via `configs`
                            removed from its schema. Every member is enabled by default, zoom
                            included. The single-tool options `display_number` and
                            `enable_zoom` are not fields of a toolset entry — it carries only
                            `type`, `configs`, and `cache_control`; zoom is controlled
                            via `configs.zoom.enabled`.

                            - `JsonValue type = "computer_toolset_20260801"`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaComputerToolsetConfigs> configs`

                              Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                              - `Optional<BetaComputerTypeConfig> type`

                                `type`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerCursorPositionConfig> cursorPosition`

                                `cursor_position`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerDoubleClickConfig> doubleClick`

                                `double_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerHoldKeyConfig> holdKey`

                                `hold_key`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerKeyConfig> key`

                                `key`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerLeftClickConfig> leftClick`

                                `left_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerLeftClickDragConfig> leftClickDrag`

                                `left_click_drag`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerLeftMouseDownConfig> leftMouseDown`

                                `left_mouse_down`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerLeftMouseUpConfig> leftMouseUp`

                                `left_mouse_up`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerMiddleClickConfig> middleClick`

                                `middle_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerMouseMoveConfig> mouseMove`

                                `mouse_move`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerRightClickConfig> rightClick`

                                `right_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerScreenshotConfig> screenshot`

                                `screenshot`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerScrollConfig> scroll`

                                `scroll`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerTripleClickConfig> tripleClick`

                                `triple_click`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerWaitConfig> wait`

                                `wait`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                              - `Optional<BetaComputerZoomConfig> zoom`

                                `zoom`'s config overrides.

                                - `Optional<Boolean> deferLoading`

                                  Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                                - `Optional<Boolean> enabled`

                                  Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `class BetaToolTextEditor20250124`

                            - `JsonValue type = "text_editor_20250124"`

                            - `JsonValue name = "str_replace_editor"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolTextEditor20250429`

                            - `JsonValue type = "text_editor_20250429"`

                            - `JsonValue name = "str_replace_based_edit_tool"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolTextEditor20250728`

                            - `JsonValue type = "text_editor_20250728"`

                            - `JsonValue name = "str_replace_based_edit_tool"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<List<InputExample>> inputExamples`

                            - `Optional<Long> maxCharacters`

                              Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaWebSearchTool20250305`

                            - `JsonValue type = "web_search_20250305"`

                            - `JsonValue name = "web_search"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                            - `Optional<List<String>> blockedDomains`

                              If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaUserLocation> userLocation`

                              Parameters for the user's location. Used to provide more relevant search results.

                              - `JsonValue type = "approximate"`

                              - `Optional<String> city`

                                The city of the user.

                                minLength: 1, maxLength: 255

                              - `Optional<String> country`

                                The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                                minLength: 2, maxLength: 2

                              - `Optional<String> region`

                                The region of the user.

                                minLength: 1, maxLength: 255

                              - `Optional<String> timezone`

                                The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                                minLength: 1, maxLength: 255

                          - `class BetaWebFetchTool20250910`

                            - `JsonValue type = "web_fetch_20250910"`

                            - `JsonValue name = "web_fetch"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              List of domains to allow fetching from

                            - `Optional<List<String>> blockedDomains`

                              List of domains to block fetching from

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaCitationsConfigParam> citations`

                              Citations configuration for fetched documents. Citations are disabled by default.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxContentTokens`

                              Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                              minimum: 1

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaWebFetchUrlSources> urlSources`

                              Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                              - `Optional<ClientToolResults> clientToolResults`

                                Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                                - `class BetaWebFetchUrlSourceAll`

                                  The `url_sources` variant under which a source contributes in
                                  full: every result of the tool filter's source, or all user input.

                                  - `JsonValue type = "all"`

                                - `class BetaWebFetchUrlSourceNone`

                                  The `url_sources` variant under which a source contributes nothing:
                                  no result of the tool filter's source, or no user input.

                                  - `JsonValue type = "none"`

                                - `class BetaWebFetchUrlSourceOnly`

                                  The tool filter variant under which only the named tools' results
                                  contribute.

                                  - `JsonValue type = "only"`

                                  - `List<BetaWebFetchUrlSourceToolReference> tools`

                                    - `JsonValue type = "tool_reference"`

                                    - `String name`

                                - `class BetaWebFetchUrlSourceExcept`

                                  The tool filter variant under which every result but the named
                                  tools' contributes.

                                  - `JsonValue type = "except"`

                                  - `List<BetaWebFetchUrlSourceToolReference> tools`

                                    - `JsonValue type = "tool_reference"`

                                    - `String name`

                              - `Optional<ServerToolResults> serverToolResults`

                                Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                                - `class BetaWebFetchUrlSourceAll`

                                  The `url_sources` variant under which a source contributes in
                                  full: every result of the tool filter's source, or all user input.

                                - `class BetaWebFetchUrlSourceNone`

                                  The `url_sources` variant under which a source contributes nothing:
                                  no result of the tool filter's source, or no user input.

                                - `class BetaWebFetchUrlSourceOnly`

                                  The tool filter variant under which only the named tools' results
                                  contribute.

                                - `class BetaWebFetchUrlSourceExcept`

                                  The tool filter variant under which every result but the named
                                  tools' contributes.

                              - `Optional<UserInput> userInput`

                                Whether URLs in user messages are fetchable: "all" or "none".

                                - `class BetaWebFetchUrlSourceAll`

                                  The `url_sources` variant under which a source contributes in
                                  full: every result of the tool filter's source, or all user input.

                                - `class BetaWebFetchUrlSourceNone`

                                  The `url_sources` variant under which a source contributes nothing:
                                  no result of the tool filter's source, or no user input.

                          - `class BetaWebSearchTool20260209`

                            - `JsonValue type = "web_search_20260209"`

                            - `JsonValue name = "web_search"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                            - `Optional<List<String>> blockedDomains`

                              If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaUserLocation> userLocation`

                              Parameters for the user's location. Used to provide more relevant search results.

                          - `class BetaWebFetchTool20260209`

                            - `JsonValue type = "web_fetch_20260209"`

                            - `JsonValue name = "web_fetch"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              List of domains to allow fetching from

                            - `Optional<List<String>> blockedDomains`

                              List of domains to block fetching from

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaCitationsConfigParam> citations`

                              Citations configuration for fetched documents. Citations are disabled by default.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxContentTokens`

                              Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                              minimum: 1

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaWebFetchUrlSources> urlSources`

                              Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                          - `class BetaWebFetchTool20260309`

                            Web fetch tool with use_cache parameter for bypassing cached content.

                            - `JsonValue type = "web_fetch_20260309"`

                            - `JsonValue name = "web_fetch"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              List of domains to allow fetching from

                            - `Optional<List<String>> blockedDomains`

                              List of domains to block fetching from

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaCitationsConfigParam> citations`

                              Citations configuration for fetched documents. Citations are disabled by default.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxContentTokens`

                              Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                              minimum: 1

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaWebFetchUrlSources> urlSources`

                              Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                            - `Optional<Boolean> useCache`

                              Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                          - `class BetaWebSearchTool20260318`

                            - `JsonValue type = "web_search_20260318"`

                            - `JsonValue name = "web_search"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                            - `Optional<List<String>> blockedDomains`

                              If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<ResponseInclusion> responseInclusion`

                              How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                              - `FULL("full")`

                              - `EXCLUDED("excluded")`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaUserLocation> userLocation`

                              Parameters for the user's location. Used to provide more relevant search results.

                          - `class BetaWebFetchTool20260318`

                            - `JsonValue type = "web_fetch_20260318"`

                            - `JsonValue name = "web_fetch"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<List<String>> allowedDomains`

                              List of domains to allow fetching from

                            - `Optional<List<String>> blockedDomains`

                              List of domains to block fetching from

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaCitationsConfigParam> citations`

                              Citations configuration for fetched documents. Citations are disabled by default.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxContentTokens`

                              Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                              minimum: 1

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<ResponseInclusion> responseInclusion`

                              How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                              - `FULL("full")`

                              - `EXCLUDED("excluded")`

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                            - `Optional<BetaWebFetchUrlSources> urlSources`

                              Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                            - `Optional<Boolean> useCache`

                              Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                          - `class BetaAdvisorTool20260301`

                            - `JsonValue type = "advisor_20260301"`

                            - `Model model`

                              The model that will complete your prompt.

                              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                              - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

                                Powerful intelligence for coding, knowledge work, and long-running agents

                              - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

                                Efficient model for coding and agents

                              - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

                                Built for the most ambitious work in coding, enterprise workflows, and the sciences

                              - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

                                Built for the most demanding cybersecurity and life sciences research, available through verification programs

                              - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

                                Fastest model for high-volume, real-time tasks

                              - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

                                Efficient model for coding and agents

                              - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

                                Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                              - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

                                Powerful intelligence for coding, knowledge work, and long-running agents

                              - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

                                Our most capable model for cybersecurity and biology research, available through trusted access programs

                              - `CLAUDE_SONNET_5("claude-sonnet-5")`

                                Efficient model for coding and agents

                              - `CLAUDE_FABLE_5("claude-fable-5")`

                                Next generation of intelligence for the hardest knowledge work and coding problems

                              - `CLAUDE_MYTHOS_5("claude-mythos-5")`

                                Most capable model for cybersecurity and biology research

                              - `CLAUDE_OPUS_5("claude-opus-5")`

                                Powerful intelligence for long-running agents and coding

                              - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

                                Powerful intelligence for long-running agents and coding

                              - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

                                Powerful intelligence for long-running agents and coding

                              - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

                                Powerful intelligence for long-running agents and coding

                              - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

                                Best combination of speed and intelligence

                              - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

                              - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

                              - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

                                **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                                Powerful intelligence for long-running agents and coding

                              - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

                                **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                                Powerful intelligence for long-running agents and coding

                            - `JsonValue name = "advisor"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<BetaCacheControlEphemeral> caching`

                              Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Long> maxTokens`

                              Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                              minimum: 1024

                            - `Optional<Long> maxUses`

                              Maximum number of times the tool can be used in the API request.

                              minimum: 1

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolSearchToolBm25_20251119`

                            - `Type type`

                              - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

                              - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                            - `JsonValue name = "tool_search_tool_bm25"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaToolSearchToolRegex20251119`

                            - `Type type`

                              - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

                              - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                            - `JsonValue name = "tool_search_tool_regex"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<List<AllowedCaller>> allowedCallers`

                              - `DIRECT("direct")`

                              - `CODE_EXECUTION_20250825("code_execution_20250825")`

                              - `CODE_EXECUTION_20260120("code_execution_20260120")`

                              - `CODE_EXECUTION_20260521("code_execution_20260521")`

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Boolean> deferLoading`

                              If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                            - `Optional<Boolean> strict`

                              When true, guarantees schema validation on tool names and inputs

                          - `class BetaMcpToolset`

                            Configuration for a group of tools from an MCP server.

                            Allows configuring enabled status and defer_loading for all tools
                            from an MCP server, with optional per-tool overrides.

                            - `JsonValue type = "mcp_toolset"`

                            - `String mcpServerName`

                              Name of the MCP server to configure tools for

                              minLength: 1, maxLength: 255

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Configs> configs`

                              Configuration overrides for specific tools, keyed by tool name

                              - `Optional<Boolean> deferLoading`

                              - `Optional<Boolean> enabled`

                            - `Optional<BetaMcpToolDefaultConfig> defaultConfig`

                              Default configuration applied to all tools from this server

                              - `Optional<Boolean> deferLoading`

                              - `Optional<Boolean> enabled`

                            - `Optional<List<BetaMcpToolParam>> tools`

                              The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                              - `InputSchema inputSchema`

                                The tool's input schema as the MCP server lists it, verbatim.

                              - `String name`

                                The tool's name as the MCP server lists it (not prefixed with the server name).

                                minLength: 1

                              - `Optional<String> description`

                                The tool's description as the MCP server lists it.

                          - `class BetaWaitTool20261101`

                            The tool that the model calls when it has nothing to do until a running
                            tool call has a result.

                            Declare it from the first request of a conversation, so that `tools` does not
                            change midway. A request must declare it once `messages` holds a `tool_result`
                            whose `status` is `running`, or a later result for the same call.

                            The API does not wait. After a `wait` call, send your next request when a
                            result is ready, or when any `timeout_seconds` in the `wait` call's input or
                            your `max_wait_seconds` has passed. In that request, answer the `wait` call
                            with a `tool_result` of its own, and send each ready result as a `tool_result`
                            with the `tool_use_id` of the call that it belongs to.

                            - `JsonValue type = "wait_20261101"`

                            - `JsonValue name = "wait"`

                              Name of the tool.

                              This is how the tool will be called by the model and in `tool_use` blocks.

                            - `Optional<BetaCacheControlEphemeral> cacheControl`

                              Create a cache control breakpoint at this content block.

                            - `Optional<Long> maxWaitSeconds`

                              The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                              minimum: 1, maximum: 86400

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                  - `class BetaRequestToolRemovalBlock`

                    Mid-conversation directive to withdraw a tool.

                    `tool` references a tool (or MCP toolset) by name: one declared in the
                    request's `tools` or defined earlier in `messages`. It is no longer
                    offered to the model from this point in the conversation onward.

                    - `JsonValue type = "tool_removal"`

                    - `Tool tool`

                      - `class BetaToolChangeToolReference`

                        Reference to a single tool, by the name the model uses to call it: a
                        tool declared in `tools` or defined by an earlier `tool_addition`
                        block. Does not accept the composed `{server}_{name}` form the server
                        assigns to MCP-resolved tools; use `mcp_tool_reference` or
                        `mcp_toolset_reference` for those.

                      - `class BetaToolChangeMcpToolReference`

                        Reference to a single MCP tool by its server and remote name; the
                        same `server_name`/`name` pair `mcp_tool_use` carries.

                      - `class BetaToolChangeMcpToolsetReference`

                        Reference to every tool in the named MCP server's toolset.

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

              - `class BetaRequestToolAdditionBlock`

                Mid-conversation directive to make a tool available.

                `tool` is a reference to a tool (or MCP toolset) declared in the
                request's `tools`. Under the `inline-tools-2026-09-15` beta it may
                instead be a reference to a tool defined earlier in `messages`, or a
                `tool_definition` object that carries an inline tool definition in
                `definition` (the same object a `tools` entry holds). An `mcp_toolset`
                definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
                offered to the model from this point in the conversation onward.

              - `class BetaRequestToolRemovalBlock`

                Mid-conversation directive to withdraw a tool.

                `tool` references a tool (or MCP toolset) by name: one declared in the
                request's `tools` or defined earlier in `messages`. It is no longer
                offered to the model from this point in the conversation onward.

              - `class BetaMcpToolListingBlockParam`

                The tool listing an MCP server returned while an earlier response was
                produced, as that response carried it. Send the assistant message back
                unchanged, this block included, and the server uses this listing for the
                matching `mcp_toolset` instead of asking the MCP server again.

                - `JsonValue type = "mcp_tool_listing"`

                - `String mcpServerName`

                  The name of the MCP server this listing came from, as `mcp_servers` declares it.

                  minLength: 1, maxLength: 255

                - `List<BetaMcpToolParam> tools`

                  The server's tools, exactly as the response listed them.

                  - `InputSchema inputSchema`

                    The tool's input schema as the MCP server lists it, verbatim.

                  - `String name`

                    The tool's name as the MCP server lists it (not prefixed with the server name).

                    minLength: 1

                  - `Optional<String> description`

                    The tool's description as the MCP server lists it.

              - `class BetaFallbackBlockParam`

                A `fallback` block echoed back from a prior response.

                Accepted in `messages[].content` and not rendered into the prompt; not
                validated against the request's `fallbacks` chain or top-level `model`.

                When you send the assistant turn back, keep this block in its
                original position. The block marks the boundary between content produced
                before and after a fallback hop, and the server relies on that boundary
                to validate the turn: when thinking runs flank the boundary, omitting
                the block merges them into one span the server cannot validate (the
                request is rejected), and moving it into the middle of a single run is
                likewise rejected; between non-thinking blocks the block's placement has
                no effect on thinking validation.

                Some blocks from before the turn's final `fallback` block must be left
                out when you send the turn back, and no `tool_result` is sent for a
                `tool_use` block you left out.

                See the [refusals and fallback guide](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=java#continuing-the-conversation) to learn which blocks to keep.

                - `JsonValue type = "fallback"`

                - `BetaFallbackInfoParam from`

                  Identifies one hop of a fallback transition.

                  - `Model model`

                    The model that will complete your prompt.

                    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                - `BetaFallbackInfoParam to`

                  Identifies one hop of a fallback transition.

                - `Optional<JsonValue> trigger`

                  The response block's `trigger`, echoed verbatim. Accepted and ignored by the server; any object or `null` is allowed.

          - `JsonValue role = "user"`

        - `class BetaAssistantMessageParam`

          - `BetaMessageContentParam content`

          - `JsonValue role = "assistant"`

        - `class BetaSystemMessageParam`

          - `JsonValue role = "system"`

          - `Optional<ClearAt> clearAt`

            How long this system message's text stays in front of the model. `"never"` (the default) renders it on every request that includes it. `"next_user_message"` renders it only for the user turn it follows: once a later `role: "user"` message exists in `messages` the message stays in the array (send it unchanged) but is no longer shown to the model. Only permitted on `role: "system"` messages.

            - `NEXT_USER_MESSAGE("next_user_message")`

            - `NEVER("never")`

          - `Optional<Content> content`

            - `String`

            - `List<SystemMessageContentBlock>`

              - `class BetaTextBlockParam`

              - `class BetaRequestToolAdditionBlock`

                Mid-conversation directive to make a tool available.

                `tool` is a reference to a tool (or MCP toolset) declared in the
                request's `tools`. Under the `inline-tools-2026-09-15` beta it may
                instead be a reference to a tool defined earlier in `messages`, or a
                `tool_definition` object that carries an inline tool definition in
                `definition` (the same object a `tools` entry holds). An `mcp_toolset`
                definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
                offered to the model from this point in the conversation onward.

              - `class BetaRequestToolRemovalBlock`

                Mid-conversation directive to withdraw a tool.

                `tool` references a tool (or MCP toolset) by name: one declared in the
                request's `tools` or defined earlier in `messages`. It is no longer
                offered to the model from this point in the conversation onward.

          - `Optional<BetaSystemMessageOutputConfig> outputConfig`

            Per-message output configuration on a role:"system" input message.

            Fields here apply per-turn; `format` remains top-level only. An
            empty `{}` is accepted on a message that carries content; a message
            with neither content nor output_config fields is rejected.

            - `Optional<Effort> effort`

              How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

              Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

              - `LOW("low")`

              - `MEDIUM("medium")`

              - `HIGH("high")`

              - `XHIGH("xhigh")`

              - `MAX("max")`

      - `Model model`

        The model that will complete your prompt.

        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `Optional<BetaBillingPolicy> billingPolicy`

        Declares which organization is billed for this request. `{"type": "billing_policy", "bill_to": "user_profile"}` bills the customer behind the user profile named in the `anthropic-user-profile-id` header, instead of your organization. If that customer has not linked an Anthropic organization to the profile, or has not allowed your organization to bill it, the request is rejected rather than billed to you. Omit the field, or send `"bill_to": "self"` (the default), to be billed as usual.

        Message Batches does not currently support billing the customer behind a user profile. In a batch, omit the field or send `"bill_to": "self"`. A request in a batch that sets `"bill_to": "user_profile"` gets an `errored` result with an `invalid_request_error`, nobody is billed for it, and the batch's other requests run as usual.

        - `JsonValue type = "billing_policy"`

        - `Optional<BetaBillTo> billTo`

          Who is billed. `self`, the default, bills your organization, as if `billing_policy` were omitted. `user_profile` bills the customer behind the user profile the request names; if that customer has not linked an Anthropic organization to the profile, or has not allowed your organization to bill it, the request is rejected rather than billed to you.

          - `SELF("self")`

          - `USER_PROFILE("user_profile")`

      - `Optional<BetaCacheControlEphemeral> cacheControl`

        Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

      - `Optional<BetaCompactionConfig> compaction`

        Compaction configuration.

        When set on `POST /v1/messages`, the request is a compaction request: the conversation in `messages` is summarized and the response holds only the resulting `compaction` block (`stop_reason` `"compaction"`), which later requests send first in `messages` in place of the messages it summarizes. `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the count it returns is for the conversation in `messages` as sent. Cannot be combined with `context_management`.

        - `JsonValue type = "summarize"`

        - `Optional<String> instructions`

          Replaces the server's default summarization prompt for this request. An empty or whitespace-only value counts as absent.

          maxLength: 16384

      - `Optional<Container> container`

        Container identifier for reuse across requests.

        - `class BetaContainerParams`

          Container parameters with skills to be loaded.

          - `Optional<String> id`

            Container id

          - `Optional<List<BetaSkillParams>> skills`

            List of skills to load in the container

            maxItems: 20

            - `Type type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `ANTHROPIC("anthropic")`

              - `CUSTOM("custom")`

            - `String skillId`

              Skill ID

              minLength: 1, maxLength: 64

            - `Optional<String> version`

              Skill version or 'latest' for most recent version

              minLength: 1, maxLength: 64

        - `String`

      - `Optional<BetaContextManagementConfig> contextManagement`

        Context management configuration.

        This allows you to control how Claude manages context across multiple requests, such as whether to clear function results or not.

        - `Optional<List<Edit>> edits`

          List of context management edits to apply

          - `class BetaClearToolUses20250919Edit`

            - `JsonValue type = "clear_tool_uses_20250919"`

            - `Optional<BetaInputTokensClearAtLeast> clearAtLeast`

              Minimum number of tokens that must be cleared when triggered. Context will only be modified if at least this many tokens can be removed.

              - `JsonValue type = "input_tokens"`

              - `long value`

                minimum: 0

            - `Optional<ClearToolInputs> clearToolInputs`

              Whether to clear all tool inputs (bool) or specific tool inputs to clear (list)

              - `boolean`

              - `List<String>`

            - `Optional<List<String>> excludeTools`

              Tool names whose uses are preserved from clearing

            - `Optional<BetaToolUsesKeep> keep`

              Number of tool uses to retain in the conversation

              - `JsonValue type = "tool_uses"`

              - `long value`

                minimum: 0

            - `Optional<Trigger> trigger`

              Condition that triggers the context management strategy

              - `class BetaInputTokensTrigger`

                - `JsonValue type = "input_tokens"`

                - `long value`

                  minimum: 1

              - `class BetaToolUsesTrigger`

                - `JsonValue type = "tool_uses"`

                - `long value`

                  minimum: 1

          - `class BetaClearThinking20251015Edit`

            - `JsonValue type = "clear_thinking_20251015"`

            - `Optional<Keep> keep`

              Number of most recent assistant turns to keep thinking blocks for. Older turns will have their thinking blocks removed.

              - `class BetaThinkingTurns`

                - `JsonValue type = "thinking_turns"`

                - `long value`

                  minimum: 1

              - `class BetaAllThinkingTurns`

                - `JsonValue type = "all"`

              - `JsonValue`

          - `class BetaCompact20260112Edit`

            Automatically compact older context when reaching the configured trigger threshold.

            - `JsonValue type = "compact_20260112"`

            - `Optional<String> instructions`

              Additional instructions for summarization.

            - `Optional<Boolean> pauseAfterCompaction`

              Whether to pause after compaction and return the compaction block to the user.

            - `Optional<BetaInputTokensTrigger> trigger`

              When to trigger compaction. Defaults to 150000 input tokens.

      - `Optional<BetaDiagnosticsParam> diagnostics`

        Request-level diagnostics. Supply `previous_message_id` to have the response include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence from that prior request.

        - `Optional<String> previousMessageId`

          The `id` (`msg_...`) from this client's previous /v1/messages response. The server compares that request's prompt fingerprint against this one and returns `diagnostics.cache_miss_reason` when the prompt-cache prefix could not be reused. Pass `null` on the first turn to opt in without a prior message to compare.

          maxLength: 256

      - `Optional<FallbackCreditToken> fallbackCreditToken`

        The `fallback_credit_token` from a prior refusal's `stop_details`.

        When a preceding request was refused and returned a `fallback_credit_token`,
        pass that code here on the retry to have the retry's cache-creation tokens
        for the prefix that was warm on the refused model billed at the cache-read
        rate. Must be redeemed by the same organization and workspace, with the same
        request body (optionally extended by one appended `assistant` message whose
        content is the partial text — with any trailing whitespace stripped from
        the final text block — and paired server-tool blocks streamed before the
        refusal; the appended-assistant form is not available for requests with
        `output_format` set or forced `tool_choice`), on an eligible fallback
        model, on the same platform,
        and within 5 minutes of the refusal; a mismatch is a 400. A token minted
        mid-server-tool-loop whose partial content was continuable may only be
        redeemed with the appended-assistant form — if an exact-body retry is
        rejected with a 400 saying the token must be redeemed by continuing the
        partial response, retry with the appended-assistant form instead.

        When the appended-assistant form is used on a model that otherwise disallows
        assistant-turn prefill, this token also authorizes that one prefill.

        - `String`

        - `class BetaFallbackCreditTokenParam`

          Object form of `fallback_credit_token`: the token plus a redemption
          mode.

          Requires `anthropic-beta: fallback-credit-2026-07-01`; without that
          header the field accepts the bare string only. The bare string and the
          mode-less object are equivalent (both select `strict`), so wrapping
          an existing token changes nothing by itself.

          - `String token`

            The opaque `fallback_credit_token` from a prior refusal's `stop_details` — the same string the bare-string form carries.

            minLength: 1, maxLength: 2048

          - `Optional<Mode> mode`

            How a failing token affects the retry. `strict` (the default, and the bare-string behavior): a failing redemption is a 400 and the retry is not served. `best_effort`: the retry is served either way — a token-layer failure no longer rejects the request; the retry proceeds at normal price and the outcome is reported on the response's `usage.fallback_credit`. Two failures stay hard in both modes: a malformed token, and combining `fallback_credit_token` with `fallbacks`.

            - `STRICT("strict")`

            - `BEST_EFFORT("best_effort")`

      - `Optional<BetaFallbacksParam> fallbacks`

        Opt-in server-side retry on one or more substitute models when the requested model declines for policy reasons. Tried in order: if the first entry also declines, the second is tried, and so on. Some models don't support fallbacks; on those models, a list of fallback models returns a 400 error. See [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=java#server-side-fallback). The string "default" requests the requested model's server-defined default fallback configuration. On a model that doesn't support fallbacks, the request runs on the requested model alone, so a declined request stays declined.

        - `List<BetaFallbackParam>`

          - `Model model`

            The model that will complete your prompt.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `Optional<Long> maxTokens`

            The `max_tokens` for the fallback attempt that uses this `fallbacks` entry's `model`, in place of the request's `max_tokens`. If you leave it out or set it to `null`, the attempt uses the request's `max_tokens`.

            See the [refusals and fallback guide](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=java#naming-your-own-fallback-models) to learn more about fallback entries.

          - `Optional<BetaOutputConfig> outputConfig`

            Output parameters for the fallback attempt that uses this `fallbacks` entry's `model`, combined with the request's `output_config` one field at a time.

            - `format`: If you leave it out, the attempt uses the request's `format`. If you set it to `null`, the attempt runs without a format.
            - `effort`: If you leave it out, the attempt uses the request's `effort` when `model` supports that level with the attempt's `thinking`. If the request doesn't set `effort`, if `model` doesn't support the level, or if you set `effort` to `null`, the attempt runs at the default effort of `model`.
            - `task_budget`: If you leave it out, the attempt uses the request's `task_budget` when `model` accepts a task budget of that size. If the request doesn't set `task_budget`, if `model` doesn't accept it, or if you set `task_budget` to `null`, the attempt runs without a task budget.

            Set `output_config` to `null` to run the attempt without a format or a task budget, at the default effort of `model`.

            These rules apply with the `server-side-fallback-2026-07-01` beta header.

            - `Optional<Effort> effort`

              How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

              Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

              - `LOW("low")`

              - `MEDIUM("medium")`

              - `HIGH("high")`

              - `XHIGH("xhigh")`

              - `MAX("max")`

            - `Optional<BetaJsonOutputFormat> format`

              A schema to specify Claude's output format in responses. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=java)

              - `JsonValue type = "json_schema"`

              - `Schema schema`

                The JSON schema of the format

            - `Optional<BetaTokenTaskBudget> taskBudget`

              Configuration for token budget tracking across contexts.

              - `JsonValue type = "tokens"`

                The budget type. Currently only 'tokens' is supported.

              - `long total`

                Total token budget across all contexts in the session.

                minimum: 1024

              - `Optional<Long> remaining`

                Remaining tokens in the budget. Use this to track usage across contexts when implementing compaction client-side. Defaults to total if not provided.

                minimum: 0

          - `Optional<Speed> speed`

            The inference speed mode for the fallback attempt that uses this `fallbacks` entry's `model`. If you leave it out, the attempt runs at `fast` speed only when the request sets `speed` to `fast` and your organization can use fast mode on `model`.

            Otherwise, or when you set this field to `null`, the attempt runs at `standard` speed.

            These rules apply with the `server-side-fallback-2026-07-01` beta header.

            - `STANDARD("standard")`

            - `FAST("fast")`

          - `Optional<Thinking> thinking`

            The thinking configuration for the fallback attempt that uses this `fallbacks` entry's `model`. If you leave it out, the attempt uses the request's `thinking` when `model` supports that thinking `type`.

            If you leave it out and the request's thinking `type` is `between_tools` but `model` doesn't support `between_tools`, the attempt uses `disabled` if `model` supports it. Otherwise, if `model` doesn't support the request's thinking `type`, if the request doesn't set `thinking`, or if you set this field to `null`, the attempt uses the thinking `type` that `model` uses when a request leaves out `thinking`. The request's `thinking.display` still applies where `model` allows it.

            These rules apply with the `server-side-fallback-2026-07-01` beta header.

            - `class BetaThinkingConfigEnabled`

              - `JsonValue type = "enabled"`

              - `long budgetTokens`

                Determines how many tokens Claude can use for its internal reasoning process. Larger budgets can enable more thorough analysis for complex problems, improving response quality.

                Must be ≥1024 and less than `max_tokens`.

                See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

                minimum: 1024

              - `Optional<BetaThinkingBlockBinding> blockBinding`

                Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default.

                - `Optional<BetaThinkingPrefixMismatchBehavior> prefixMismatchBehavior`

                  "error" (default) | "drop_block". What happens when a thinking block in `messages` fails the conversation check (it was created in a different conversation, or the messages before it have changed since). "error" fails the request with a 400 error. "drop_block" removes the failing blocks and the request proceeds; each removal is reported in `input_transformations`.

                  - `ERROR("error")`

                  - `DROP_BLOCK("drop_block")`

              - `Optional<Display> display`

                Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=java#controlling-thinking-display).

                - `SUMMARIZED("summarized")`

                - `OMITTED("omitted")`

                - `UPDATES("updates")`

                - `TITLES("titles")`

            - `class BetaThinkingConfigDisabled`

              - `JsonValue type = "disabled"`

            - `class BetaThinkingConfigBetweenTools`

              - `JsonValue type = "between_tools"`

            - `class BetaThinkingConfigAdaptive`

              - `JsonValue type = "adaptive"`

              - `Optional<BetaThinkingBlockBinding> blockBinding`

                Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default.

              - `Optional<Display> display`

                Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=java#controlling-thinking-display).

                - `SUMMARIZED("summarized")`

                - `OMITTED("omitted")`

                - `UPDATES("updates")`

                - `TITLES("titles")`

        - `JsonValue`

      - `Optional<String> inferenceGeo`

        Specifies the geographic region for inference processing. If not specified, the workspace's `default_inference_geo` is used.

      - `Optional<List<BetaRequestMcpServerUrlDefinition>> mcpServers`

        MCP servers to be utilized in this request

        maxItems: 20

        - `JsonValue type = "url"`

        - `String name`

        - `String url`

        - `Optional<String> authorizationToken`

        - `Optional<BetaRequestMcpServerToolConfiguration> toolConfiguration`

          - `Optional<List<String>> allowedTools`

          - `Optional<Boolean> enabled`

      - `Optional<BetaMetadata> metadata`

        An object describing metadata about the request.

        - `Optional<String> userId`

          An external identifier for the user who is associated with the request.

          This should be a uuid, hash value, or other opaque identifier. Anthropic may use this id to help detect abuse. Do not include any identifying information such as name, email address, or phone number.

          maxLength: 512

      - `Optional<BetaOutputConfig> outputConfig`

        Configuration options for the model's output, such as the output format.

      - `Optional<BetaResumptionParam> resumption`

        With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server timeout, `pause_turn` or a refusal leaves any incomplete block out of `content`, and `stop_details.resumption` says whether a token continues the turn. After a refusal, the token is for another model. `{"type": "disabled"}`, the default, returns no token.

        - `class BetaResumptionEnabled`

          Pause the turn at a limit.

          - `JsonValue type = "enabled"`

          - `Optional<String> token`

            The token in `stop_details.resumption` of the response that this request continues.

        - `class BetaResumptionDisabled`

          End the response at a limit.

          - `JsonValue type = "disabled"`

      - `Optional<Long> serverTimeoutMinutes`

        How many minutes the server works on the request: an integer from 15 to 60. The default is 60. The value is an upper bound and is not precise. A request that is still running at the timeout ends in a `timeout_error`. With `resumption` enabled, it ends with `stop_reason: "server_timeout"` instead, unless it has no new output or the server cannot stop it cleanly. A client that enables `resumption` can set its own timeout to the same value.

        minimum: 15, maximum: 60

      - `Optional<ServiceTier> serviceTier`

        Determines whether to use priority capacity (if available) or standard capacity for this request.

        Anthropic offers different levels of service for your API requests. See [service-tiers](https://platform.claude.com/docs/en/api/service-tiers?sdk_languages=java) for details.

        - `AUTO("auto")`

        - `STANDARD_ONLY("standard_only")`

      - `Optional<Speed> speed`

        The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

        Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=java) for which models.

        - `STANDARD("standard")`

        - `FAST("fast")`

      - `Optional<List<String>> stopSequences`

        Custom text sequences that will cause the model to stop generating.

        Our models will normally stop when they have naturally completed their turn, which will result in a response `stop_reason` of `"end_turn"`.

        If you want the model to stop generating when it encounters custom strings of text, you can use the `stop_sequences` parameter. If the model encounters one of the custom sequences, the response `stop_reason` value will be `"stop_sequence"` and the response `stop_sequence` value will contain the matched stop sequence.

      - `Optional<Boolean> stream`

        Whether to incrementally stream the response using server-sent events. When `true`, SDKs return a raw event stream.

        In the TypeScript, Python and Ruby SDKs, the recommended way to stream is `messages.stream()`. It sets `stream` for you and accumulates the events into the final message. See [Streaming with SDKs](https://platform.claude.com/docs/en/build-with-claude/streaming?sdk_languages=java#streaming-with-sdks) for an example in each language.

      - `Optional<System> system`

        System prompt.

        A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=java#give-claude-a-role).

        - `String`

        - `List<BetaTextBlockParam>`

          - `JsonValue type = "text"`

          - `String text`

            minLength: 1

          - `Optional<BetaCacheControlEphemeral> cacheControl`

            Create a cache control breakpoint at this content block.

          - `Optional<List<BetaTextCitationParam>> citations`

      - `Optional<BetaThinkingConfigParam> thinking`

        Configuration for Claude's thinking.

        With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

        Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=java#configuring-thinking) for each model's behavior.

        - `class BetaThinkingConfigEnabled`

        - `class BetaThinkingConfigDisabled`

        - `class BetaThinkingConfigBetweenTools`

        - `class BetaThinkingConfigAdaptive`

      - `Optional<BetaMessageThreadParam> thread`

        Server-held conversation state (a Thread). `{"type": "create"}` asks the server to hold this conversation's state under the response's `id`; `{"type": "continue", "previous_message_id": ...}` resumes from a previous response so only the new turn's messages are sent. The response shape is unchanged.

        - `class BetaThreadCreateParams`

          Start holding conversation state under this response's `id`.

          - `JsonValue type = "create"`

        - `class BetaThreadContinueParams`

          Resume from the response named by `previous_message_id`.

          - `JsonValue type = "continue"`

          - `String previousMessageId`

            The `id` of the previous response in this Thread.

      - `Optional<BetaToolChoice> toolChoice`

        How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

        - `class BetaToolChoiceAuto`

          The model will automatically decide whether to use tools.

          - `JsonValue type = "auto"`

          - `Optional<Boolean> disableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output at most one tool use.

        - `class BetaToolChoiceAny`

          The model will use any available tools.

          - `JsonValue type = "any"`

          - `Optional<Boolean> disableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output exactly one tool use.

        - `class BetaToolChoiceTool`

          The model will use the specified tool with `tool_choice.name`.

          - `JsonValue type = "tool"`

          - `String name`

            The name of the tool to use.

          - `Optional<Boolean> disableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output exactly one tool use.

        - `class BetaToolChoiceNone`

          The model will not be allowed to use tools.

          - `JsonValue type = "none"`

      - `Optional<List<BetaToolUnion>> tools`

        Definitions of tools that the model may use.

        If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

        There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=java), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=java)).

        Each tool definition includes:

        * `name`: Name of the tool.
        * `description`: Optional, but strongly-recommended description of the tool.
        * `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the tool `input` shape that the model will produce in `tool_use` output content blocks.

        For example, if you defined `tools` as:

        ```json
        [
          {
            "name": "get_stock_price",
            "description": "Get the current stock price for a given ticker symbol.",
            "input_schema": {
              "type": "object",
              "properties": {
                "ticker": {
                  "type": "string",
                  "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
                }
              },
              "required": ["ticker"]
            }
          }
        ]
        ```

        And then asked the model "What's the S&P 500 at today?", the model might produce `tool_use` content blocks in the response like this:

        ```json
        [
          {
            "type": "tool_use",
            "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
            "name": "get_stock_price",
            "input": { "ticker": "^GSPC" }
          }
        ]
        ```

        You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an input, and return the following back to the model in a subsequent `user` message:

        ```json
        [
          {
            "type": "tool_result",
            "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
            "content": "259.75 USD"
          }
        ]
        ```

        Tools can be used for workflows that include running client-side tools and functions, or more generally whenever you want the model to produce a particular JSON structure of output.

        See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=java) for more details.

        - `class BetaTool`

        - `class BetaToolBash20241022`

        - `class BetaToolBash20250124`

        - `class BetaCodeExecutionTool20250522`

        - `class BetaCodeExecutionTool20250825`

        - `class BetaCodeExecutionTool20260120`

          A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

          REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

          See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

        - `class BetaCodeExecutionTool20260521`

          Code execution tool with REPL state persistence.

        - `class BetaBrowserToolset20260801`

          The browser toolset: a single `tools[]` entry (carrying no
          `name`) that declares the browser tool family. The model is served
          the family's tool with any members disabled via `configs` removed
          from its schema.

        - `class BetaToolComputerUse20241022`

        - `class BetaMemoryTool20250818`

        - `class BetaToolComputerUse20250124`

        - `class BetaToolTextEditor20241022`

        - `class BetaToolComputerUse20251124`

        - `class BetaComputerToolset20260801`

          The computer toolset: a single `tools[]` entry (carrying no
          `name`) that declares the computer tool family. The model is
          served the family's tool with any members disabled via `configs`
          removed from its schema. Every member is enabled by default, zoom
          included. The single-tool options `display_number` and
          `enable_zoom` are not fields of a toolset entry — it carries only
          `type`, `configs`, and `cache_control`; zoom is controlled
          via `configs.zoom.enabled`.

        - `class BetaToolTextEditor20250124`

        - `class BetaToolTextEditor20250429`

        - `class BetaToolTextEditor20250728`

        - `class BetaWebSearchTool20250305`

        - `class BetaWebFetchTool20250910`

        - `class BetaWebSearchTool20260209`

        - `class BetaWebFetchTool20260209`

        - `class BetaWebFetchTool20260309`

          Web fetch tool with use_cache parameter for bypassing cached content.

        - `class BetaWebSearchTool20260318`

        - `class BetaWebFetchTool20260318`

        - `class BetaAdvisorTool20260301`

        - `class BetaToolSearchToolBm25_20251119`

        - `class BetaToolSearchToolRegex20251119`

        - `class BetaMcpToolset`

          Configuration for a group of tools from an MCP server.

          Allows configuring enabled status and defer_loading for all tools
          from an MCP server, with optional per-tool overrides.

        - `class BetaWaitTool20261101`

          The tool that the model calls when it has nothing to do until a running
          tool call has a result.

          Declare it from the first request of a conversation, so that `tools` does not
          change midway. A request must declare it once `messages` holds a `tool_result`
          whose `status` is `running`, or a later result for the same call.

          The API does not wait. After a `wait` call, send your next request when a
          result is ready, or when any `timeout_seconds` in the `wait` call's input or
          your `max_wait_seconds` has passed. In that request, answer the `wait` call
          with a `tool_result` of its own, and send each ready result as a `tool_result`
          with the `tool_use_id` of the call that it belongs to.

      - `Optional<BetaJsonOutputFormat> outputFormat`

        **Deprecated**: Use `output_config.format` instead. This parameter will be removed in a future release.

        A schema to specify Claude's output format in responses. `output_config.format` replaces this parameter. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=java)

### Returns

- `class BetaMessageBatch`

  - `JsonValue type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<OffsetDateTime> archivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `Optional<OffsetDateTime> cancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `Optional<OffsetDateTime> endedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `OffsetDateTime expiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `ProcessingStatus processingStatus`

    Processing status of the Message Batch.

    - `IN_PROGRESS("in_progress")`

    - `CANCELING("canceling")`

    - `ENDED("ended")`

  - `BetaMessageBatchRequestCounts requestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `long canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `long errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `long expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `long processing`

      Number of requests in the Message Batch that are processing.

    - `long succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `Optional<String> resultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `CmekKeyDisabledException` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `WorkspaceHumanReviewDisabledException` (HTTP status 400, error code `workspace_human_review_disabled`)

  The request's Workspace has Human Review turned off, and this operation is not available there. Use a Workspace with Human Review on.

- `LinkedBillingRequiredException` (HTTP status 403, error code `linked_billing_required`)

  The organization can only send requests that are billed to a customer through Linked billing. This request doesn't bill a user profile, or it bills one that's linked to the organization itself. Set `billing_policy.bill_to` to `"user_profile"` and name the customer's user profile in the `anthropic-user-profile-id` header.

- `EnforcedSpendLimitReachedException` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchCreateParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BatchCreateParams params = BatchCreateParams.builder()
            .addRequest(BatchCreateParams.Request.builder()
                .customId("my-custom-id-1")
                .params(BatchCreateParams.Request.Params.builder()
                    .maxTokens(1024L)
                    .addUserMessage("Hello, world")
                    .model(Model.CLAUDE_OPUS_5_5)
                    .build())
                .build())
            .build();
        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().create(params);
    }
}
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchCreateParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        BatchCreateParams params = BatchCreateParams.builder()
            .addRequest(BatchCreateParams.Request.builder()
                .customId("my-custom-id-1")
                .params(BatchCreateParams.Request.Params.builder()
                    .maxTokens(1024L)
                    .addUserMessage("Hello, world")
                    .model(Model.CLAUDE_OPUS_5_5)
                    .build())
                .build())
            .build();
        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().create(params);
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchCreateParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        BatchCreateParams params = BatchCreateParams.builder()
            .addRequest(BatchCreateParams.Request.builder()
                .customId("my-custom-id-1")
                .params(BatchCreateParams.Request.Params.builder()
                    .maxTokens(1024L)
                    .addUserMessage("Hello, world")
                    .model(Model.CLAUDE_OPUS_5_5)
                    .build())
                .build())
            .build();
        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().create(params);
    }
}
```

## Retrieve a Message Batch

`BetaMessageBatch beta().messages().batches().retrieve(params = BatchRetrieveParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/messages/batches/{message_batch_id}`

This endpoint is idempotent and can be used to poll for Message Batch completion. To access the results of a Message Batch, make a request to the `results_url` field in the response.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchRetrieveParams params`

  - `Optional<String> messageBatchId` (path parameter)

    ID of the Message Batch.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

### Returns

- `class BetaMessageBatch`

  - `JsonValue type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<OffsetDateTime> archivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `Optional<OffsetDateTime> cancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `Optional<OffsetDateTime> endedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `OffsetDateTime expiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `ProcessingStatus processingStatus`

    Processing status of the Message Batch.

    - `IN_PROGRESS("in_progress")`

    - `CANCELING("canceling")`

    - `ENDED("ended")`

  - `BetaMessageBatchRequestCounts requestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `long canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `long errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `long expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `long processing`

      Number of requests in the Message Batch that are processing.

    - `long succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `Optional<String> resultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchRetrieveParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().retrieve("message_batch_id");
    }
}
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchRetrieveParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().retrieve("message_batch_id");
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchRetrieveParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().retrieve("message_batch_id");
    }
}
```

## List Message Batches

`BatchListPage beta().messages().batches().list(params = BatchListParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/messages/batches`

List all Message Batches within a Workspace. Most recently created batches are returned first.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchListParams params`

  - `Optional<String> afterId` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately after this object.

  - `Optional<String> beforeId` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately before this object.

  - `Optional<Long> limit` (query parameter)

    Number of items to return per page.

    Defaults to `20`. Ranges from `1` to `1000`.

    minimum: 1, maximum: 1000

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

### Returns

- `class BetaMessageBatch`

  - `JsonValue type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<OffsetDateTime> archivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `Optional<OffsetDateTime> cancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `Optional<OffsetDateTime> endedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `OffsetDateTime expiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `ProcessingStatus processingStatus`

    Processing status of the Message Batch.

    - `IN_PROGRESS("in_progress")`

    - `CANCELING("canceling")`

    - `ENDED("ended")`

  - `BetaMessageBatchRequestCounts requestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `long canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `long errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `long expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `long processing`

      Number of requests in the Message Batch that are processing.

    - `long succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `Optional<String> resultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchListPage;
import com.anthropic.models.beta.messages.batches.BatchListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BatchListPage page = client.beta().messages().batches().list();
    }
}
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
      "archived_at": "2024-08-20T18:37:24.100435Z",
      "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
      "created_at": "2024-08-20T18:37:24.100435Z",
      "ended_at": "2024-08-20T18:37:24.100435Z",
      "expires_at": "2024-08-20T18:37:24.100435Z",
      "processing_status": "in_progress",
      "request_counts": {
        "canceled": 10,
        "errored": 30,
        "expired": 10,
        "processing": 100,
        "succeeded": 50
      },
      "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
      "type": "message_batch"
    }
  ],
  "first_id": "first_id",
  "has_more": true,
  "last_id": "last_id"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchListPage;
import com.anthropic.models.beta.messages.batches.BatchListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        BatchListPage page = client.beta().messages().batches().list();
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchListPage;
import com.anthropic.models.beta.messages.batches.BatchListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        BatchListPage page = client.beta().messages().batches().list();
    }
}
```

## Cancel a Message Batch

`BetaMessageBatch beta().messages().batches().cancel(params = BatchCancelParams.none(), requestOptions = RequestOptions.none())`

**POST** `/v1/messages/batches/{message_batch_id}/cancel`

Batches may be canceled any time before processing ends. Once cancellation is initiated, the batch enters a `canceling` state, at which time the system may complete any in-progress, non-interruptible requests before finalizing cancellation.

The number of canceled requests is specified in `request_counts`. To determine which requests were canceled, check the individual results within the batch. Note that cancellation may not result in any canceled requests if they were non-interruptible.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchCancelParams params`

  - `Optional<String> messageBatchId` (path parameter)

    ID of the Message Batch.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

### Returns

- `class BetaMessageBatch`

  - `JsonValue type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<OffsetDateTime> archivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `Optional<OffsetDateTime> cancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `Optional<OffsetDateTime> endedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `OffsetDateTime expiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `ProcessingStatus processingStatus`

    Processing status of the Message Batch.

    - `IN_PROGRESS("in_progress")`

    - `CANCELING("canceling")`

    - `ENDED("ended")`

  - `BetaMessageBatchRequestCounts requestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `long canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `long errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `long expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `long processing`

      Number of requests in the Message Batch that are processing.

    - `long succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `Optional<String> resultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchCancelParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().cancel("message_batch_id");
    }
}
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchCancelParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().cancel("message_batch_id");
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchCancelParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        BetaMessageBatch betaMessageBatch = client.beta().messages().batches().cancel("message_batch_id");
    }
}
```

## Delete a Message Batch

`BetaDeletedMessageBatch beta().messages().batches().delete(params = BatchDeleteParams.none(), requestOptions = RequestOptions.none())`

**DELETE** `/v1/messages/batches/{message_batch_id}`

Delete a Message Batch.

Message Batches can only be deleted once they've finished processing. If you'd like to delete an in-progress batch, you must first cancel it.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchDeleteParams params`

  - `Optional<String> messageBatchId` (path parameter)

    ID of the Message Batch.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

### Returns

- `class BetaDeletedMessageBatch`

  - `JsonValue type = "message_batch_deleted"`

    Deleted object type.

    For Message Batches, this is always `"message_batch_deleted"`.

  - `String messageBatchId`

    ID of the Message Batch.

  - `String id`

    **Deprecated**: Use `message_batch_id` instead; `id` always has the same value.

    ID of the Message Batch.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchDeleteParams;
import com.anthropic.models.beta.messages.batches.BetaDeletedMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BetaDeletedMessageBatch betaDeletedMessageBatch = client.beta().messages().batches().delete("message_batch_id");
    }
}
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "message_batch_id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "type": "message_batch_deleted"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.batches.BatchDeleteParams;
import com.anthropic.models.beta.messages.batches.BetaDeletedMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        BetaDeletedMessageBatch betaDeletedMessageBatch = client.beta().messages().batches().delete("message_batch_id");
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchDeleteParams;
import com.anthropic.models.beta.messages.batches.BetaDeletedMessageBatch;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        BetaDeletedMessageBatch betaDeletedMessageBatch = client.beta().messages().batches().delete("message_batch_id");
    }
}
```

## Retrieve Message Batch results

`StreamResponse<BetaMessageBatchIndividualResponse> beta().messages().batches().resultsStreaming(params = BatchResultsParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/messages/batches/{message_batch_id}/results`

Streams the results of a Message Batch as a `.jsonl` file.

Each line in the file is a JSON object containing the result of a single request in the Message Batch. Results are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=java)

### Parameters

- `BatchResultsParams params`

  - `Optional<String> messageBatchId` (path parameter)

    ID of the Message Batch.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

### Returns

- `class BetaMessageBatchIndividualResponse`

  This is a single line in the response `.jsonl` file and does not represent the response as a whole.

  - `String customId`

    Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

    Must be unique for each request within the Message Batch.

  - `BetaMessageBatchResult result`

    Processing result for this request.

    Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

    - `class BetaMessageBatchSucceededResult`

      - `JsonValue type = "succeeded"`

      - `BetaMessage message`

        - `JsonValue type = "message"`

          Object type.

          For Messages, this is always `"message"`.

        - `String id`

          Unique object identifier.

          The format and length of IDs may change over time.

        - `Optional<BetaContainer> container`

          Information about the container used in this request.

          This will be non-null if a container tool (e.g. code execution) was used.

          - `String id`

            Identifier for the container used in this request

          - `OffsetDateTime expiresAt`

            The time at which the container will expire.

            format: date-time

          - `Optional<List<BetaContainerSkill>> skills`

            Skills loaded in the container

            - `Type type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `ANTHROPIC("anthropic")`

              - `CUSTOM("custom")`

            - `String skillId`

              Skill ID

              minLength: 1, maxLength: 64

            - `String version`

              The resolved version: a skill version ID for custom skills.

              minLength: 1, maxLength: 64

        - `List<BetaContentBlock> content`

          Content generated by the model.

          This is an array of content blocks, each of which has a `type` that determines its shape.

          Example:

          ```json
          [{"type": "text", "text": "Hi, I'm Claude."}]
          ```

          If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

          For example, if the input `messages` were:

          ```json
          [
            {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
            {"role": "assistant", "content": "The best answer is ("}
          ]
          ```

          Then the response `content` might be:

          ```json
          [{"type": "text", "text": "B)"}]
          ```

          - `class BetaTextBlock`

            - `JsonValue type = "text"`

            - `Optional<List<BetaTextCitation>> citations`

              Citations supporting the text block.

              The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

              - `class BetaCitationCharLocation`

                - `JsonValue type = "char_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endCharIndex`

                - `Optional<String> fileId`

                - `long startCharIndex`

                  minimum: 0

              - `class BetaCitationPageLocation`

                - `JsonValue type = "page_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endPageNumber`

                - `Optional<String> fileId`

                - `long startPageNumber`

                  minimum: 1

              - `class BetaCitationContentBlockLocation`

                - `JsonValue type = "content_block_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `Optional<String> fileId`

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `class BetaCitationsWebSearchResultLocation`

                - `JsonValue type = "web_search_result_location"`

                - `String citedText`

                - `String encryptedIndex`

                - `Optional<String> title`

                  maxLength: 512

                - `String url`

              - `class BetaCitationSearchResultLocation`

                - `JsonValue type = "search_result_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `long searchResultIndex`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `String source`

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `Optional<String> title`

            - `String text`

          - `class BetaThinkingBlock`

            - `JsonValue type = "thinking"`

            - `String signature`

              A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

              This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

            - `String thinking`

              The text of Claude's thinking process for this block.

          - `class BetaRedactedThinkingBlock`

            - `JsonValue type = "redacted_thinking"`

            - `String data`

              The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

              Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java#redacted-thinking-blocks) for details.

          - `class BetaToolUseBlock`

            - `JsonValue type = "tool_use"`

            - `String id`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input input`

            - `String name`

              minLength: 1

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

                - `JsonValue type = "direct"`

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `JsonValue type = "code_execution_20250825"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `class BetaServerToolCaller20260120`

                - `JsonValue type = "code_execution_20260120"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<String> toolsetName`

              For a toolset member tool_use, the toolset family.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class BetaServerToolUseBlock`

            - `JsonValue type = "server_tool_use"`

            - `String id`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Input input`

            - `Name name`

              - `ADVISOR("advisor")`

              - `WEB_SEARCH("web_search")`

              - `WEB_FETCH("web_fetch")`

              - `CODE_EXECUTION("code_execution")`

              - `BASH_CODE_EXECUTION("bash_code_execution")`

              - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

              - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

              - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaWebSearchToolResultBlock`

            - `JsonValue type = "web_search_tool_result"`

            - `BetaWebSearchToolResultBlockContent content`

              - `class BetaWebSearchToolResultError`

                - `JsonValue type = "web_search_tool_result_error"`

                - `BetaWebSearchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `QUERY_TOO_LONG("query_too_long")`

                  - `REQUEST_TOO_LARGE("request_too_large")`

              - `List<BetaWebSearchResultBlock>`

                - `JsonValue type = "web_search_result"`

                - `String encryptedContent`

                - `Optional<String> pageAge`

                - `String title`

                - `String url`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaWebFetchToolResultBlock`

            - `JsonValue type = "web_fetch_tool_result"`

            - `Content content`

              - `class BetaWebFetchToolResultErrorBlock`

                - `JsonValue type = "web_fetch_tool_result_error"`

                - `BetaWebFetchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `URL_TOO_LONG("url_too_long")`

                  - `URL_NOT_ALLOWED("url_not_allowed")`

                  - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

                  - `URL_NOT_ACCESSIBLE("url_not_accessible")`

                  - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `UNAVAILABLE("unavailable")`

                  - `CONTENT_TOO_LARGE("content_too_large")`

              - `class BetaWebFetchBlock`

                - `JsonValue type = "web_fetch_result"`

                - `BetaDocumentBlock content`

                  - `JsonValue type = "document"`

                  - `Optional<BetaCitationConfig> citations`

                    Citation configuration for the document

                    - `boolean enabled`

                  - `Source source`

                    - `class BetaBase64PdfSource`

                      - `JsonValue type = "base64"`

                      - `String data`

                        format: byte

                      - `JsonValue mediaType = "application/pdf"`

                    - `class BetaPlainTextSource`

                      - `JsonValue type = "text"`

                      - `String data`

                      - `JsonValue mediaType = "text/plain"`

                  - `Optional<String> title`

                    The title of the document

                - `Optional<String> retrievedAt`

                  ISO 8601 timestamp when the content was retrieved

                - `String url`

                  Fetched content URL

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaAdvisorToolResultBlock`

            - `JsonValue type = "advisor_tool_result"`

            - `Content content`

              - `class BetaAdvisorToolResultError`

                - `JsonValue type = "advisor_tool_result_error"`

                - `ErrorCode errorCode`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `PROMPT_TOO_LONG("prompt_too_long")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `OVERLOADED("overloaded")`

                  - `UNAVAILABLE("unavailable")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `MODEL_NOT_FOUND("model_not_found")`

              - `class BetaAdvisorResultBlock`

                - `JsonValue type = "advisor_result"`

                - `Optional<String> stopReason`

                  The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`). `max_tokens` indicates the advisor's output was truncated at the tool's `max_tokens` value or the advisor model's policy cap.

                - `String text`

              - `class BetaAdvisorRedactedResultBlock`

                - `JsonValue type = "advisor_redacted_result"`

                - `String encryptedContent`

                  Opaque blob containing the advisor's output. Round-trip verbatim; do not inspect or modify.

                - `Optional<String> stopReason`

                  The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`).

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaCodeExecutionToolResultBlock`

            - `JsonValue type = "code_execution_tool_result"`

            - `BetaCodeExecutionToolResultBlockContent content`

              - `class BetaCodeExecutionToolResultError`

                - `JsonValue type = "code_execution_tool_result_error"`

                - `BetaCodeExecutionToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `class BetaCodeExecutionResultBlock`

                - `JsonValue type = "code_execution_result"`

                - `List<BetaCodeExecutionOutputBlock> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

              - `class BetaEncryptedCodeExecutionResultBlock`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

                The API returns this block in place of `code_execution_result` when the code called the web search tool.

                See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=java) to learn more about programmatic tool calling.

                - `JsonValue type = "encrypted_code_execution_result"`

                - `List<BetaCodeExecutionOutputBlock> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `String encryptedStdout`

                - `long returnCode`

                - `String stderr`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaBashCodeExecutionToolResultBlock`

            - `JsonValue type = "bash_code_execution_tool_result"`

            - `Content content`

              - `class BetaBashCodeExecutionToolResultError`

                - `JsonValue type = "bash_code_execution_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

              - `class BetaBashCodeExecutionResultBlock`

                - `JsonValue type = "bash_code_execution_result"`

                - `List<BetaBashCodeExecutionOutputBlock> content`

                  - `JsonValue type = "bash_code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaTextEditorCodeExecutionToolResultBlock`

            - `JsonValue type = "text_editor_code_execution_tool_result"`

            - `Content content`

              - `class BetaTextEditorCodeExecutionToolResultError`

                - `JsonValue type = "text_editor_code_execution_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `FILE_NOT_FOUND("file_not_found")`

                - `Optional<String> errorMessage`

              - `class BetaTextEditorCodeExecutionViewResultBlock`

                - `JsonValue type = "text_editor_code_execution_view_result"`

                - `String content`

                - `FileType fileType`

                  - `TEXT("text")`

                  - `IMAGE("image")`

                  - `PDF("pdf")`

                - `Optional<Long> numLines`

                - `Optional<Long> startLine`

                - `Optional<Long> totalLines`

              - `class BetaTextEditorCodeExecutionCreateResultBlock`

                - `JsonValue type = "text_editor_code_execution_create_result"`

                - `boolean isFileUpdate`

              - `class BetaTextEditorCodeExecutionStrReplaceResultBlock`

                - `JsonValue type = "text_editor_code_execution_str_replace_result"`

                - `Optional<List<String>> lines`

                - `Optional<Long> newLines`

                - `Optional<Long> newStart`

                - `Optional<Long> oldLines`

                - `Optional<Long> oldStart`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaToolSearchToolResultBlock`

            - `JsonValue type = "tool_search_tool_result"`

            - `Content content`

              - `class BetaToolSearchToolResultError`

                - `JsonValue type = "tool_search_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `Optional<String> errorMessage`

              - `class BetaToolSearchToolSearchResultBlock`

                - `JsonValue type = "tool_search_tool_search_result"`

                - `List<BetaToolReferenceBlock> toolReferences`

                  - `JsonValue type = "tool_reference"`

                  - `String toolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaMcpToolUseBlock`

            - `JsonValue type = "mcp_tool_use"`

            - `String id`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input input`

            - `String name`

              The name of the MCP tool

            - `String serverName`

              The name of the MCP server

          - `class BetaMcpToolResultBlock`

            - `JsonValue type = "mcp_tool_result"`

            - `Content content`

              - `String`

              - `List<BetaMcpToolResultContent>`

                - `class BetaTextBlock`

                - `class BetaMcpToolResultImageBlock`

                  An image that an MCP tool returned. A `text` block takes the place of an image that is left out.

                  - `JsonValue type = "image"`

                  - `Source source`

                    The image's media type and base64 data.

                    - `class BetaBase64ImageSource`

                      - `JsonValue type = "base64"`

                      - `String data`

                        format: byte

                      - `MediaType mediaType`

                        - `IMAGE_JPEG("image/jpeg")`

                        - `IMAGE_PNG("image/png")`

                        - `IMAGE_GIF("image/gif")`

                        - `IMAGE_WEBP("image/webp")`

            - `boolean isError`

            - `String toolUseId`

              pattern: ^[a-zA-Z0-9_-]+$

          - `class BetaContainerUploadBlock`

            Response model for a file uploaded to the container.

            - `JsonValue type = "container_upload"`

            - `String fileId`

          - `class BetaCompactionBlock`

            A summary that stands in for the messages it summarizes.

            A block that carries a `signature` (the compact-2026-09-04 beta) never has
            null content. A block without a `signature` has null content when no
            summary was produced. A block with null content can be sent back as
            returned, and the server ignores it.

            - `JsonValue type = "compaction"`

            - `Optional<String> content`

              The summary text, or null when no summary was produced. Never null on a block that carries a `signature`.

            - `Optional<String> encryptedContent`

              Opaque metadata from prior compaction, to be round-tripped verbatim

            - `Optional<String> signature`

              Signature over the summary, to be sent back with the block verbatim

            - `Optional<List<ToolChange>> toolChanges`

              Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that take the request's `tools` to the tool set in effect when the summarized messages end. Absent, never `[]`, when those messages held no tool block or the server did not record the changes. The request's `tools` then apply after the summary, and a caller that still needs the changes sends them itself in a `role: "system"` message after the block. Send the block back unchanged. `null` and `[]` sent back mean absent.

              - `class BetaResponseToolAdditionBlock`

                An entry of a `compaction` block's `tool_changes`: a tool the
                compacted range made available, as a reference to a `tools` entry or
                MCP toolset, or as the tool definition in effect at the end of the
                range, by value. Send it back unchanged.

                - `JsonValue type = "tool_addition"`

                - `Tool tool`

                  The tool made available: a reference to a `tools` entry or MCP toolset, or a `tool_definition` carrying the definition by value.

                  - `class BetaResponseToolChangeToolReference`

                    Reference to a single tool, by the name the model uses to call it, as
                    a `compaction` block's `tool_changes` entry reports it: a tool
                    declared in `tools` or defined by an earlier `tool_addition` block.
                    Send it back unchanged with the block.

                    - `JsonValue type = "tool_reference"`

                    - `String name`

                  - `class BetaResponseToolChangeMcpToolReference`

                    Reference to a single MCP tool, by its server and its name on that
                    server, as a `compaction` block's `tool_changes` entry reports it.
                    Send it back unchanged with the block.

                    - `JsonValue type = "mcp_tool_reference"`

                    - `String name`

                    - `String serverName`

                  - `class BetaResponseToolChangeMcpToolsetReference`

                    Reference to every tool in the named MCP server's toolset, as a
                    `compaction` block's `tool_changes` entry reports it. Send it back
                    unchanged with the block.

                    - `JsonValue type = "mcp_toolset_reference"`

                    - `String serverName`

                  - `class BetaToolChangeToolDefinition`

                    A tool defined by value, as a `compaction` block's `tool_changes` entry
                    reports it: `definition` is the tool's definition as it was sent, in the
                    form of a `tools` entry, without `cache_control`. Send it back unchanged
                    with the block.

                    - `JsonValue type = "tool_definition"`

                    - `BetaResponseToolUnion definition`

                      - `class BetaResponseTool`

                        A custom tool definition, as sent.

                        - `Optional<Type> type`

                        - `BetaResponseToolInputSchema inputSchema`

                          [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                          This defines the shape of the `input` that your tool accepts and that the model will produce.

                          - `JsonValue type = "object"`

                          - `Optional<Properties> properties`

                          - `Optional<List<String>> required`

                        - `String name`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                          minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<String> description`

                          Description of what this tool does.

                          Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                        - `Optional<Boolean> eagerInputStreaming`

                          Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolBash20241022`

                        - `JsonValue type = "bash_20241022"`

                        - `JsonValue name = "bash"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                          - `JsonValue type = "ephemeral"`

                          - `Optional<Ttl> ttl`

                            The time-to-live for the cache control breakpoint.

                            This may be one the following values:

                            - `5m`: 5 minutes
                            - `1h`: 1 hour

                            Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                            - `TTL_5M("5m")`

                            - `TTL_1H("1h")`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolBash20250124`

                        - `JsonValue type = "bash_20250124"`

                        - `JsonValue name = "bash"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20250522`

                        - `JsonValue type = "code_execution_20250522"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20250825`

                        - `JsonValue type = "code_execution_20250825"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20260120`

                        A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                        REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                        See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

                        - `JsonValue type = "code_execution_20260120"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20260521`

                        Code execution tool with REPL state persistence.

                        - `JsonValue type = "code_execution_20260521"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaBrowserToolset20260801`

                        The browser toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the browser tool family. The model is served
                        the family's tool with any members disabled via `configs` removed
                        from its schema.

                        - `JsonValue type = "browser_toolset_20260801"`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaBrowserToolsetConfigs> configs`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Optional<BetaBrowserTypeConfig> type`

                            `type`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserCloseTabConfig> closeTab`

                            `close_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserDoubleClickConfig> doubleClick`

                            `double_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFileUploadConfig> fileUpload`

                            `file_upload`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFindConfig> find`

                            `find`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFormInputConfig> formInput`

                            `form_input`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserGetPageTextConfig> getPageText`

                            `get_page_text`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserHoldKeyConfig> holdKey`

                            `hold_key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserHoverConfig> hover`

                            `hover`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserJavascriptExecConfig> javascriptExec`

                            `javascript_exec`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserKeyConfig> key`

                            `key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftClickConfig> leftClick`

                            `left_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftClickDragConfig> leftClickDrag`

                            `left_click_drag`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftMouseDownConfig> leftMouseDown`

                            `left_mouse_down`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftMouseUpConfig> leftMouseUp`

                            `left_mouse_up`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserListTabsConfig> listTabs`

                            `list_tabs`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserMiddleClickConfig> middleClick`

                            `middle_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserMouseMoveConfig> mouseMove`

                            `mouse_move`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserNavigateConfig> navigate`

                            `navigate`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserNewTabConfig> newTab`

                            `new_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadConsoleConfig> readConsole`

                            `read_console`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadNetworkConfig> readNetwork`

                            `read_network`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadPageConfig> readPage`

                            `read_page`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserRightClickConfig> rightClick`

                            `right_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScreenshotConfig> screenshot`

                            `screenshot`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScrollConfig> scroll`

                            `scroll`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScrollToConfig> scrollTo`

                            `scroll_to`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserSwitchTabConfig> switchTab`

                            `switch_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserTripleClickConfig> tripleClick`

                            `triple_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserWaitConfig> wait`

                            `wait`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserZoomConfig> zoom`

                            `zoom`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `class BetaToolComputerUse20241022`

                        - `JsonValue type = "computer_20241022"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaMemoryTool20250818`

                        - `JsonValue type = "memory_20250818"`

                        - `JsonValue name = "memory"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolComputerUse20250124`

                        - `JsonValue type = "computer_20250124"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20241022`

                        - `JsonValue type = "text_editor_20241022"`

                        - `JsonValue name = "str_replace_editor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolComputerUse20251124`

                        - `JsonValue type = "computer_20251124"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<Boolean> enableZoom`

                          Whether to enable an action to take a zoomed-in screenshot of the screen.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaComputerToolset20260801`

                        The computer toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the computer tool family. The model is
                        served the family's tool with any members disabled via `configs`
                        removed from its schema. Every member is enabled by default, zoom
                        included. The single-tool options `display_number` and
                        `enable_zoom` are not fields of a toolset entry — it carries only
                        `type`, `configs`, and `cache_control`; zoom is controlled
                        via `configs.zoom.enabled`.

                        - `JsonValue type = "computer_toolset_20260801"`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaComputerToolsetConfigs> configs`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Optional<BetaComputerTypeConfig> type`

                            `type`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerCursorPositionConfig> cursorPosition`

                            `cursor_position`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerDoubleClickConfig> doubleClick`

                            `double_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerHoldKeyConfig> holdKey`

                            `hold_key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerKeyConfig> key`

                            `key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftClickConfig> leftClick`

                            `left_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftClickDragConfig> leftClickDrag`

                            `left_click_drag`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftMouseDownConfig> leftMouseDown`

                            `left_mouse_down`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftMouseUpConfig> leftMouseUp`

                            `left_mouse_up`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerMiddleClickConfig> middleClick`

                            `middle_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerMouseMoveConfig> mouseMove`

                            `mouse_move`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerRightClickConfig> rightClick`

                            `right_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerScreenshotConfig> screenshot`

                            `screenshot`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerScrollConfig> scroll`

                            `scroll`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerTripleClickConfig> tripleClick`

                            `triple_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerWaitConfig> wait`

                            `wait`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerZoomConfig> zoom`

                            `zoom`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `class BetaToolTextEditor20250124`

                        - `JsonValue type = "text_editor_20250124"`

                        - `JsonValue name = "str_replace_editor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20250429`

                        - `JsonValue type = "text_editor_20250429"`

                        - `JsonValue name = "str_replace_based_edit_tool"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20250728`

                        - `JsonValue type = "text_editor_20250728"`

                        - `JsonValue name = "str_replace_based_edit_tool"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Long> maxCharacters`

                          Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaWebSearchTool20250305`

                        - `JsonValue type = "web_search_20250305"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                          - `JsonValue type = "approximate"`

                          - `Optional<String> city`

                            The city of the user.

                            minLength: 1, maxLength: 255

                          - `Optional<String> country`

                            The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                            minLength: 2, maxLength: 2

                          - `Optional<String> region`

                            The region of the user.

                            minLength: 1, maxLength: 255

                          - `Optional<String> timezone`

                            The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                            minLength: 1, maxLength: 255

                      - `class BetaWebFetchTool20250910`

                        - `JsonValue type = "web_fetch_20250910"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                          - `Optional<Boolean> enabled`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                          - `Optional<ClientToolResults> clientToolResults`

                            Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                              - `JsonValue type = "all"`

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                              - `JsonValue type = "none"`

                            - `class BetaWebFetchUrlSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                              - `JsonValue type = "only"`

                              - `List<BetaWebFetchUrlSourceToolReference> tools`

                                - `JsonValue type = "tool_reference"`

                                - `String name`

                            - `class BetaWebFetchUrlSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                              - `JsonValue type = "except"`

                              - `List<BetaWebFetchUrlSourceToolReference> tools`

                                - `JsonValue type = "tool_reference"`

                                - `String name`

                          - `Optional<ServerToolResults> serverToolResults`

                            Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                            - `class BetaWebFetchUrlSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                            - `class BetaWebFetchUrlSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                          - `Optional<UserInput> userInput`

                            Whether URLs in user messages are fetchable: "all" or "none".

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                      - `class BetaWebSearchTool20260209`

                        - `JsonValue type = "web_search_20260209"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `class BetaWebFetchTool20260209`

                        - `JsonValue type = "web_fetch_20260209"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `class BetaWebFetchTool20260309`

                        Web fetch tool with use_cache parameter for bypassing cached content.

                        - `JsonValue type = "web_fetch_20260309"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `Optional<Boolean> useCache`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `class BetaWebSearchTool20260318`

                        - `JsonValue type = "web_search_20260318"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<ResponseInclusion> responseInclusion`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `FULL("full")`

                          - `EXCLUDED("excluded")`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `class BetaWebFetchTool20260318`

                        - `JsonValue type = "web_fetch_20260318"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<ResponseInclusion> responseInclusion`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `FULL("full")`

                          - `EXCLUDED("excluded")`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `Optional<Boolean> useCache`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `class BetaAdvisorTool20260301`

                        - `JsonValue type = "advisor_20260301"`

                        - `Model model`

                          The model that will complete your prompt.

                          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                          - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

                            Built for the most ambitious work in coding, enterprise workflows, and the sciences

                          - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

                            Built for the most demanding cybersecurity and life sciences research, available through verification programs

                          - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

                            Fastest model for high-volume, real-time tasks

                          - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

                            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                          - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

                            Our most capable model for cybersecurity and biology research, available through trusted access programs

                          - `CLAUDE_SONNET_5("claude-sonnet-5")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5("claude-fable-5")`

                            Next generation of intelligence for the hardest knowledge work and coding problems

                          - `CLAUDE_MYTHOS_5("claude-mythos-5")`

                            Most capable model for cybersecurity and biology research

                          - `CLAUDE_OPUS_5("claude-opus-5")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

                            Best combination of speed and intelligence

                          - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

                          - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

                          - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                        - `JsonValue name = "advisor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCacheControlEphemeral> caching`

                          Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxTokens`

                          Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                          minimum: 1024

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolSearchToolBm25_20251119`

                        - `Type type`

                          - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

                          - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                        - `JsonValue name = "tool_search_tool_bm25"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolSearchToolRegex20251119`

                        - `Type type`

                          - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

                          - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                        - `JsonValue name = "tool_search_tool_regex"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaMcpToolset`

                        Configuration for a group of tools from an MCP server.

                        Allows configuring enabled status and defer_loading for all tools
                        from an MCP server, with optional per-tool overrides.

                        - `JsonValue type = "mcp_toolset"`

                        - `String mcpServerName`

                          Name of the MCP server to configure tools for

                          minLength: 1, maxLength: 255

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Configs> configs`

                          Configuration overrides for specific tools, keyed by tool name

                          - `Optional<Boolean> deferLoading`

                          - `Optional<Boolean> enabled`

                        - `Optional<BetaMcpToolDefaultConfig> defaultConfig`

                          Default configuration applied to all tools from this server

                          - `Optional<Boolean> deferLoading`

                          - `Optional<Boolean> enabled`

                        - `Optional<List<BetaMcpToolParam>> tools`

                          The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                          - `InputSchema inputSchema`

                            The tool's input schema as the MCP server lists it, verbatim.

                          - `String name`

                            The tool's name as the MCP server lists it (not prefixed with the server name).

                            minLength: 1

                          - `Optional<String> description`

                            The tool's description as the MCP server lists it.

                      - `class BetaWaitTool20261101`

                        The tool that the model calls when it has nothing to do until a running
                        tool call has a result.

                        Declare it from the first request of a conversation, so that `tools` does not
                        change midway. A request must declare it once `messages` holds a `tool_result`
                        whose `status` is `running`, or a later result for the same call.

                        The API does not wait. After a `wait` call, send your next request when a
                        result is ready, or when any `timeout_seconds` in the `wait` call's input or
                        your `max_wait_seconds` has passed. In that request, answer the `wait` call
                        with a `tool_result` of its own, and send each ready result as a `tool_result`
                        with the `tool_use_id` of the call that it belongs to.

                        - `JsonValue type = "wait_20261101"`

                        - `JsonValue name = "wait"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Long> maxWaitSeconds`

                          The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                          minimum: 1, maximum: 86400

              - `class BetaResponseToolRemovalBlock`

                An entry of a `compaction` block's `tool_changes`: a tool of the
                request's `tools` (or an MCP tool or toolset) that the compacted range
                withdrew. Send it back unchanged.

                - `JsonValue type = "tool_removal"`

                - `Tool tool`

                  A reference to the withdrawn `tools` entry, MCP tool or MCP toolset.

                  - `class BetaResponseToolChangeToolReference`

                    Reference to a single tool, by the name the model uses to call it, as
                    a `compaction` block's `tool_changes` entry reports it: a tool
                    declared in `tools` or defined by an earlier `tool_addition` block.
                    Send it back unchanged with the block.

                  - `class BetaResponseToolChangeMcpToolReference`

                    Reference to a single MCP tool, by its server and its name on that
                    server, as a `compaction` block's `tool_changes` entry reports it.
                    Send it back unchanged with the block.

                  - `class BetaResponseToolChangeMcpToolsetReference`

                    Reference to every tool in the named MCP server's toolset, as a
                    `compaction` block's `tool_changes` entry reports it. Send it back
                    unchanged with the block.

          - `class BetaFallbackBlock`

            Marks the point in `content` where one model's output gives way to the next.

            One block appears per hop where a preceding model actually ran this turn and
            declined. A turn where no preceding model ran and declined has no such
            boundary and carries no block — the signal for whether a fallback model
            served the response is the presence of a `fallback_message` entry in
            `usage.iterations`, not this block.

            The block is treated like a server-tool content block for streaming: it
            arrives via the standard `content_block_start` / `content_block_stop`
            pair and carries no deltas.

            - `JsonValue type = "fallback"`

            - `BetaFallbackInfo from`

              The model whose output ends at this point — the model that declined at this hop. When the declining hop is the requested model, its `model` echoes the top-level `model` string the caller sent (alias or canonical); when the declining hop is a fallback model, its `model` is that model's canonical id.

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `BetaFallbackInfo to`

              The fallback model producing the content that follows this block. Its `model` is always the canonical id.

            - `BetaFallbackRefusalTrigger trigger`

              What caused the `from` model to hand over at this hop.

              - `JsonValue type = "refusal"`

              - `Optional<Category> category`

                The policy category that triggered the `from` model's refusal at this hop. `null` when the refusal doesn't map to a named category. Same vocabulary as `stop_details.category`.

                - `CYBER("cyber")`

                  The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

                - `BIO("bio")`

                  The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

                - `FRONTIER_LLM("frontier_llm")`

                  The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

                - `REASONING_EXTRACTION("reasoning_extraction")`

                  The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

                - `GENERAL_HARMS("general_harms")`

                  The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

                - `CRYPTANALYSIS("cryptanalysis")`

                  The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

          - `class BetaMcpToolListingBlock`

            The tool listing the server fetched from an MCP server while producing
            this response. Send the assistant message back unchanged, this block
            included, so later requests use this listing instead of asking the MCP
            server again.

            - `JsonValue type = "mcp_tool_listing"`

            - `String mcpServerName`

            - `List<BetaMcpTool> tools`

              - `InputSchema inputSchema`

              - `String name`

              - `Optional<String> description`

        - `Optional<BetaContextManagementResponse> contextManagement`

          Context management response.

          Information about context management strategies applied during the request.

          - `List<AppliedEdit> appliedEdits`

            List of context management edits that were applied.

            - `class BetaClearToolUses20250919EditResponse`

              - `JsonValue type = "clear_tool_uses_20250919"`

                The type of context management edit applied.

              - `long clearedInputTokens`

                Number of input tokens cleared by this edit.

                minimum: 0

              - `long clearedToolUses`

                Number of tool uses that were cleared.

                minimum: 0

            - `class BetaClearThinking20251015EditResponse`

              - `JsonValue type = "clear_thinking_20251015"`

                The type of context management edit applied.

              - `long clearedInputTokens`

                Number of input tokens cleared by this edit.

                minimum: 0

              - `long clearedThinkingTurns`

                Number of thinking turns that were cleared.

                minimum: 0

        - `Optional<BetaDiagnostics> diagnostics`

          Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

          - `Optional<BetaCacheMissReason> cacheMissReason`

            Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

            - `class BetaCacheMissModelChanged`

              A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "model_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissSystemChanged`

              A `cache_miss_reason` for a request whose `system` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "system_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissToolsChanged`

              A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "tools_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissMessagesChanged`

              A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "messages_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissPreviousMessageNotFound`

              A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

              This doesn't mean that this request changed.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "previous_message_not_found"`

            - `class BetaCacheMissUnavailable`

              A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

              This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "unavailable"`

        - `Model model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `JsonValue role = "assistant"`

          Conversational role of the generated message.

          This will always be `"assistant"`.

        - `Optional<BetaStopDetails> stopDetails`

          Structured information about why model output stopped.

          This is `null` when the `stop_reason` has no additional detail to report.

          - `class BetaRefusalStopDetails`

            Structured information about a refusal.

            - `JsonValue type = "refusal"`

            - `Optional<Category> category`

              The policy category that triggered the refusal.

              `null` when the refusal doesn't map to a named category.

              - `CYBER("cyber")`

                The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

              - `BIO("bio")`

                The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

              - `FRONTIER_LLM("frontier_llm")`

                The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

              - `REASONING_EXTRACTION("reasoning_extraction")`

                The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

              - `GENERAL_HARMS("general_harms")`

                The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

              - `CRYPTANALYSIS("cryptanalysis")`

                The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

            - `Optional<String> explanation`

              Human-readable explanation of the refusal.

              This text is not guaranteed to be stable. `null` when no explanation is available for the category.

            - `Optional<String> fallbackCreditToken`

              Opaque code that refunds the cache-miss cost when retrying this refused
              request on the fallback model. Pass it as `fallback_credit_token` on the
              retry request. Expires 5 minutes after the refusal.

              The retry is sent either with the same request body (`system`, `messages`,
              `tools`, and other render-shaping fields), or with the same body plus one
              appended `assistant` message whose content is the partial text (with any
              trailing whitespace stripped from the final text block) and paired
              server-tool blocks from this refusal — which also authorizes that
              appended turn as an assistant-prefill continuation on models that otherwise
              disallow prefill. A token minted mid-server-tool-loop whose partial content
              was continuable may only be redeemed the second way — if a same-body retry
              is rejected with a 400 saying the token must be redeemed by continuing the
              partial response, retry the second way instead. Either way: same workspace,
              same platform; a mismatch is a 400. Resending a token for an already-warm
              prefix is permitted but yields no additional credit.

              `null` when the refused model isn't eligible for a fallback credit.

            - `Optional<Boolean> fallbackHasPrefillClaim`

              Whether the accompanying `fallback_credit_token` may be redeemed with the
              appended-assistant retry form. Only set when `fallback_credit_token` is
              present.

              `true`: retry by resending the same request body plus one appended
              `assistant` message whose content is this response's `content` with any
              trailing whitespace stripped from the final text block and unpaired
              `tool_use` blocks omitted (the same appended-turn shape described on
              `fallback_credit_token`), with the token attached. `false`: retry by
              resending the original request body unchanged, with the token attached —
              the appended-assistant form is not available for this refusal (no
              continuable partial content, or the request uses `output_format` or a
              `tool_choice` that forces tool use). One exception: when the request used
              `output_format` or a forced `tool_choice` and the refusal arrived after
              server tools (including MCP connector tools) had already executed, the
              token may not be redeemable by either retry form; if the exact-body retry
              is then rejected with a 400 saying the token must be redeemed by
              continuing the partial response, discard the token and retry without it.

              Advisory: if an appended-assistant retry is rejected with a 400 despite
              `true`, fall back to resending the original request body with the token.

            - `Optional<String> recommendedModel`

              The server's suggested retry target for this refusal. Populated when a fallback attempt could not be made (the fallback model's rate limit was exhausted, or it was overloaded); names the fallback model the caller can retry directly. Null otherwise.

            - `Optional<BetaRefusalStopDetailsResumption> resumption`

              Whether another model can take over the turn with a token. `null` when the request does not enable `resumption`. When it is set, `fallback_credit_token` and `fallback_has_prefill_claim` are `null`.

              - `class BetaResumptionAvailableOnOtherModel`

                This refusal has a token for another model.

                - `JsonValue type = "available_on_other_model"`

                - `String token`

                  Opaque token that lets another model take over the turn. Send the request again with `model` set to a permitted fallback target of the model that refused, without `fallbacks`, and with `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token. To continue the turn, end `messages` in all of the complete blocks of the turn. To start again, send none of them. The token expires 5 minutes after the refusal.

              - `class BetaResumptionUnavailable`

                This stop has no token.

                - `JsonValue type = "unavailable"`

          - `class BetaPauseStopDetails`

            The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.

            - `JsonValue type = "pause_turn"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

              - `class BetaResumptionAvailable`

                This stop has a token.

                - `JsonValue type = "available"`

                - `String token`

                  Opaque token that continues the turn. Send the request again with the response's content at the end of `messages` in an `assistant` message, and `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token.

                  Store the token and send it back unchanged, within 24 hours. It can be far larger than the rest of the response, and its size and encoding can change.

              - `class BetaResumptionUnavailable`

                This stop has no token.

          - `class BetaMaxTokensStopDetails`

            The response reached `max_tokens`.

            - `JsonValue type = "max_tokens"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

          - `class BetaServerTimeoutStopDetails`

            The response reached the server timeout.

            - `JsonValue type = "server_timeout"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

          - `class BetaEndTurnStopDetails`

            The model reached a natural stopping point.

            - `JsonValue type = "end_turn"`

          - `class BetaToolUseStopDetails`

            The model called one or more tools.

            - `JsonValue type = "tool_use"`

          - `class BetaStopSequenceStopDetails`

            The model wrote a stop sequence.

            - `JsonValue type = "stop_sequence"`

          - `class BetaCompactionStopDetails`

            The server compacted the conversation.

            - `JsonValue type = "compaction"`

          - `class BetaModelContextWindowExceededStopDetails`

            The turn filled the model's context window.

            - `JsonValue type = "model_context_window_exceeded"`

          - `class BetaSchemaEnforcementFailedStopDetails`

            The model's output didn't match your schema.

            - `JsonValue type = "schema_enforcement_failed"`

        - `Optional<BetaStopReason> stopReason`

          The reason the response stopped.

          Possible values:

          * `"end_turn"`: The model reached a natural stopping point.
          * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
          * `"stop_sequence"`: The model generated one of your `stop_sequences`.
          * `"tool_use"`: The model called one or more tools.
          * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
          * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
          * `"model_context_window_exceeded"`: The model reached its context window limit.
          * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

          This value is null only in the `message_start` event of a streaming response.

          - `END_TURN("end_turn")`

          - `MAX_TOKENS("max_tokens")`

          - `STOP_SEQUENCE("stop_sequence")`

          - `TOOL_USE("tool_use")`

          - `PAUSE_TURN("pause_turn")`

          - `SERVER_TIMEOUT("server_timeout")`

          - `COMPACTION("compaction")`

          - `REFUSAL("refusal")`

          - `MODEL_CONTEXT_WINDOW_EXCEEDED("model_context_window_exceeded")`

          - `SCHEMA_ENFORCEMENT_FAILED("schema_enforcement_failed")`

        - `Optional<String> stopSequence`

          Which custom stop sequence was generated, if any.

          This value will be a non-null string if one of your custom stop sequences was generated.

        - `BetaUsage usage`

          Billing and rate-limit usage.

          Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

          Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

          For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

          Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

            - `long ephemeral1hInputTokens`

              The number of input tokens used to create the 1 hour cache entry.

              minimum: 0

            - `long ephemeral5mInputTokens`

              The number of input tokens used to create the 5 minute cache entry.

              minimum: 0

          - `Optional<Long> cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `Optional<Long> cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `Optional<BetaFallbackCreditUsage> fallbackCredit`

            Outcome of the `fallback_credit_token` presented on this request.

            Present on every response to a non-batch request that carried a
            `fallback_credit_token`, in either redemption mode; absent otherwise (batch
            items accept and ignore the token and carry no outcome object).

            - `Status status`

              Whether the fallback-credit reprice was applied to this response's billing.

              A union discriminated on `type`. `redeemed`: the retry is billed as if
              the conversation had been on the retry model all along — including when the
              resulting shift is zero because there was nothing to move. `not_applied`:
              no reprice was applied; the arm's `reason` says why.

              - `class BetaFallbackCreditRedeemed`

                The reprice was applied: the retry is billed as if the conversation
                had been on the retry model all along.

                - `JsonValue type = "redeemed"`

              - `class BetaFallbackCreditNotApplied`

                No reprice was applied; `reason` says why.

                - `JsonValue type = "not_applied"`

                - `Reason reason`

                  Why the reprice was not applied.

                  A closed enum; additions to the redemption-check vocabulary arrive as
                  deliberate schema updates.

                  - `BODY_MISMATCH("body_mismatch")`

                  - `CONTINUATION_EXCLUDED("continuation_excluded")`

                  - `CONTINUATION_ONLY("continuation_only")`

                  - `EXPIRED("expired")`

                  - `INVALID_TARGET_MODEL("invalid_target_model")`

                  - `NOT_ENABLED("not_enabled")`

                  - `REPRICE_UNAVAILABLE("reprice_unavailable")`

                  - `TEMPORARILY_UNAVAILABLE("temporarily_unavailable")`

                  - `VARIANT_FIELDS_PRESENT("variant_fields_present")`

                  - `WRONG_ORGANIZATION("wrong_organization")`

                  - `WRONG_PLATFORM("wrong_platform")`

                  - `WRONG_WORKSPACE("wrong_workspace")`

                - `Optional<List<String>> removeToRedeem`

                  Request fields to remove before retrying, so the retry can redeem this
                  token.

                  Present exactly when `reason` is `variant_fields_present` — never null,
                  never an empty array; absent otherwise. Fields are named only from your own request, and only after
                  the sealed variant hash matched. A served best-effort retry has already
                  been billed at normal price; nothing redeems retroactively, but a corrected
                  re-send inside the token's five-minute window can still redeem.

          - `Optional<String> inferenceGeo`

            The geographic region where inference was performed for this request.

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `Optional<List<Iteration>> iterations`

            Per-iteration token usage breakdown.

            Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

            - Calculate the context window size from the last `message` entry
            - Understand token accumulation across server-side tool use loops

            A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

            - `class BetaMessageIterationUsage`

              Token usage for a sampling iteration.

              - `JsonValue type = "message"`

                Usage for a sampling iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Optional<Model> model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaCompactionIterationUsage`

              Token usage for a compaction iteration.

              - `JsonValue type = "compaction"`

                Usage for a compaction iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaAdvisorMessageIterationUsage`

              Token usage for an advisor sub-inference iteration.

              - `JsonValue type = "advisor_message"`

                Usage for an advisor sub-inference iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaFallbackMessageIterationUsage`

              Token usage for the fallback-model attempt of a server-side fallback request.

              The terminal entry of a fallback-served turn: when a fallback hop's
              output is the returned message, the entry for the iteration that
              completed it carries this type in place of `message`. A declined hop
              and the serving hop's earlier tool-loop iterations produce `message`
              entries. Whether a fallback model served the response is signalled by
              the presence of this entry in `usage.iterations`.

              - `JsonValue type = "fallback_message"`

                Usage for the fallback-model attempt that served the response

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

          - `Optional<BetaOutputTokensDetails> outputTokensDetails`

            Breakdown of output tokens by category.

            `output_tokens` remains the inclusive, authoritative total used for billing.
            This object provides a read-only decomposition for observability — for example,
            how many of the billed output tokens were spent on internal reasoning that may
            have been summarized before being returned to you.

            - `long thinkingTokens`

              Number of output tokens the model generated as internal reasoning, including
              the thinking-block delimiter tokens.

              Reflects the raw reasoning the model produced, not the (possibly shorter)
              summarized thinking text returned in the response body. It may differ from the model's exact
              generation count by a small number of tokens. Always ≤ `output_tokens`;
              `output_tokens - thinking_tokens` approximates the non-reasoning output.

              minimum: 0

          - `Optional<BetaServerToolUsage> serverToolUse`

            The number of server tool requests.

            - `long webFetchRequests`

              The number of web fetch tool requests.

              minimum: 0

            - `long webSearchRequests`

              The number of web search tool requests.

              minimum: 0

          - `Optional<ServiceTier> serviceTier`

            If the request used the priority, standard, or batch tier.

            - `STANDARD("standard")`

            - `PRIORITY("priority")`

            - `BATCH("batch")`

          - `Optional<Speed> speed`

            The inference speed mode used for this request.

            - `STANDARD("standard")`

            - `FAST("fast")`

        - `Optional<List<BetaIncompleteContentBlock>> incompleteContent`

          The block that was left out of `content` because the response stopped before the block finished. `[]` when no block was left out or the block is not shown, and in `message_start`: a streaming client builds the list from the block that closes with `incomplete: true`. Do not send an item back in a request.

          - `class BetaIncompleteTextBlock`

            - `JsonValue type = "incomplete_text"`

            - `Optional<List<BetaTextCitation>> citations`

              - `class BetaCitationCharLocation`

              - `class BetaCitationPageLocation`

              - `class BetaCitationContentBlockLocation`

              - `class BetaCitationsWebSearchResultLocation`

              - `class BetaCitationSearchResultLocation`

            - `String text`

          - `class BetaIncompleteThinkingBlock`

            - `JsonValue type = "incomplete_thinking"`

            - `String thinking`

          - `class BetaIncompleteToolUseBlock`

            - `JsonValue type = "incomplete_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String toolUseId`

            - `Optional<String> toolsetName`

            - `Optional<BetaToolUseCaller> caller`

              Which party invoked the tool call: the model directly, or a server tool on its behalf.

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaIncompleteServerToolUseBlock`

            - `JsonValue type = "incomplete_server_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String toolUseId`

            - `Optional<BetaToolUseCaller> caller`

              Which party invoked the tool call: the model directly, or a server tool on its behalf.

          - `class BetaIncompleteMcpToolUseBlock`

            - `JsonValue type = "incomplete_mcp_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String serverName`

            - `String toolUseId`

        - `Optional<List<BetaInputTransformation>> inputTransformations`

          Changes the API made to the request's input before showing it to the model,
          and blocks that failed a binding check but were left unchanged: one entry per
          block, in request order. Two entry types today. `thinking_dropped` — a
          `thinking`, `redacted_thinking` or `connector_text` block from the request's
          `messages` that was removed from the prompt instead of being shown to the
          model because it failed a binding check. `thinking_mismatch_allowed` — a
          `thinking` or `redacted_thinking` block that failed the conversation check
          (the conversation before it differs from the one it was created in, or it
          carries no record of one on a model that requires it) and was shown to the
          model all the same, because that check is not enforced for this request.
          More entry types may be added over time; ignore types you do not recognize.

          Requires `anthropic-beta: thinking-binding-controls-2026-08-01`. Present on
          every such response from a model that supports extended thinking, as `[]`
          when there is no entry to report; without the beta, blocks are removed or
          left in place all the same but nothing is reported. Removed blocks contribute
          nothing to `usage.input_tokens`; blocks left in place count as sent. When
          streaming, the array is final in `message_start`; the final `message_delta`
          event carries it only when a server-side model fallback happened mid-stream,
          in which case it holds the serving model's entries and replaces the one in
          `message_start`.

          - `class BetaThinkingDroppedInputTransformation`

            - `JsonValue type = "thinking_dropped"`

              Always `thinking_dropped` for this entry type.

            - `String path`

              Where the removed block was in your request, as `messages.{i}.content.{j}`:
              `i` indexes the `messages` array you sent and `j` that message's `content`
              array — the same form error messages use.

            - `Reason reason`

              Which binding check removed the block: `model_binding_mismatch` — it was
              created by a model whose reasoning the requested model may not read;
              `prefix_binding_mismatch` — the conversation before it differs from the
              conversation it was created in (the rest of that turn's consecutive thinking
              blocks are removed with it, each with this reason);
              `organization_binding_mismatch` — it was created under a different
              organization (an Anthropic organization, AWS account or Google Cloud project)
              and this organization is not one of its additional organizations;
              `end_user_binding_mismatch` — it was created for a different end user, or
              was removed by the consumer-organization binding. A block that would fail
              several checks reports one reason, in this order of precedence:
              `organization_binding_mismatch`, `end_user_binding_mismatch`,
              `model_binding_mismatch`, `prefix_binding_mismatch`.

              - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

              - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

              - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

              - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

          - `class BetaThinkingMismatchAllowedInputTransformation`

            - `JsonValue type = "thinking_mismatch_allowed"`

              Always `thinking_mismatch_allowed` for this entry type.

            - `String path`

              Where the block is in your request, as `messages.{i}.content.{j}`:
              `i` indexes the `messages` array you sent and `j` that message's `content`
              array — the same form error messages use.

            - `Reason reason`

              Which binding check the block failed; the block was shown to the model all
              the same. Always `prefix_binding_mismatch` today — the conversation before
              the block differs from the conversation it was created in, or the block
              carries no record of one on a model that requires it. Were the check
              enforced for this request, the block would have been removed or the request
              rejected (`thinking.block_binding.prefix_mismatch_behavior`). A removal also
              takes the rest of that turn's consecutive thinking blocks, whereas here each
              block is checked on its own, so `thinking_mismatch_allowed` entries are a
              lower bound on what enforcement would remove.

              - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

              - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

              - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

              - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

    - `class BetaMessageBatchErroredResult`

      - `JsonValue type = "errored"`

      - `BetaErrorResponse error`

        - `JsonValue type = "error"`

        - `BetaError error`

          - `class BetaInvalidRequestError`

            - `JsonValue type = "invalid_request_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaAuthenticationError`

            - `JsonValue type = "authentication_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaBillingError`

            - `JsonValue type = "billing_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaPermissionError`

            - `JsonValue type = "permission_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaNotFoundError`

            - `JsonValue type = "not_found_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaRateLimitError`

            - `JsonValue type = "rate_limit_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaGatewayTimeoutError`

            - `JsonValue type = "timeout_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaApiError`

            - `JsonValue type = "api_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaOverloadedError`

            - `JsonValue type = "overloaded_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `Optional<String> requestId`

    - `class BetaMessageBatchCanceledResult`

      - `JsonValue type = "canceled"`

    - `class BetaMessageBatchExpiredResult`

      - `JsonValue type = "expired"`

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `CmekKeyDisabledException` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.core.http.StreamResponse;
import com.anthropic.models.beta.messages.batches.BatchResultsParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatchIndividualResponse;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        StreamResponse<BetaMessageBatchIndividualResponse> betaMessageBatchIndividualResponse = client.beta().messages().batches().resultsStreaming("message_batch_id");
    }
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.core.http.StreamResponse;
import com.anthropic.models.beta.messages.batches.BatchResultsParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatchIndividualResponse;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        StreamResponse<BetaMessageBatchIndividualResponse> betaMessageBatchIndividualResponse = client.beta().messages().batches().resultsStreaming("message_batch_id");
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.core.http.StreamResponse;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.messages.batches.BatchResultsParams;
import com.anthropic.models.beta.messages.batches.BetaMessageBatchIndividualResponse;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        StreamResponse<BetaMessageBatchIndividualResponse> betaMessageBatchIndividualResponse = client.beta().messages().batches().resultsStreaming("message_batch_id");
    }
}
```

## Domain types

### Beta Deleted Message Batch

- `class BetaDeletedMessageBatch`

  - `JsonValue type = "message_batch_deleted"`

    Deleted object type.

    For Message Batches, this is always `"message_batch_deleted"`.

  - `String messageBatchId`

    ID of the Message Batch.

  - `String id`

    **Deprecated**: Use `message_batch_id` instead; `id` always has the same value.

    ID of the Message Batch.

### Beta Message Batch

- `class BetaMessageBatch`

  - `JsonValue type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<OffsetDateTime> archivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `Optional<OffsetDateTime> cancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `Optional<OffsetDateTime> endedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `OffsetDateTime expiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `ProcessingStatus processingStatus`

    Processing status of the Message Batch.

    - `IN_PROGRESS("in_progress")`

    - `CANCELING("canceling")`

    - `ENDED("ended")`

  - `BetaMessageBatchRequestCounts requestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `long canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `long errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `long expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `long processing`

      Number of requests in the Message Batch that are processing.

    - `long succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `Optional<String> resultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Beta Message Batch Canceled Result

- `class BetaMessageBatchCanceledResult`

  - `JsonValue type = "canceled"`

### Beta Message Batch Errored Result

- `class BetaMessageBatchErroredResult`

  - `JsonValue type = "errored"`

  - `BetaErrorResponse error`

    - `JsonValue type = "error"`

    - `BetaError error`

      - `class BetaInvalidRequestError`

        - `JsonValue type = "invalid_request_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaAuthenticationError`

        - `JsonValue type = "authentication_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaBillingError`

        - `JsonValue type = "billing_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaPermissionError`

        - `JsonValue type = "permission_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaNotFoundError`

        - `JsonValue type = "not_found_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaRateLimitError`

        - `JsonValue type = "rate_limit_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaGatewayTimeoutError`

        - `JsonValue type = "timeout_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaApiError`

        - `JsonValue type = "api_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BetaOverloadedError`

        - `JsonValue type = "overloaded_error"`

          The broad category of the error.

        - `String message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

    - `Optional<String> requestId`

### Beta Message Batch Expired Result

- `class BetaMessageBatchExpiredResult`

  - `JsonValue type = "expired"`

### Beta Message Batch Individual Response

- `class BetaMessageBatchIndividualResponse`

  This is a single line in the response `.jsonl` file and does not represent the response as a whole.

  - `String customId`

    Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

    Must be unique for each request within the Message Batch.

  - `BetaMessageBatchResult result`

    Processing result for this request.

    Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

    - `class BetaMessageBatchSucceededResult`

      - `JsonValue type = "succeeded"`

      - `BetaMessage message`

        - `JsonValue type = "message"`

          Object type.

          For Messages, this is always `"message"`.

        - `String id`

          Unique object identifier.

          The format and length of IDs may change over time.

        - `Optional<BetaContainer> container`

          Information about the container used in this request.

          This will be non-null if a container tool (e.g. code execution) was used.

          - `String id`

            Identifier for the container used in this request

          - `OffsetDateTime expiresAt`

            The time at which the container will expire.

            format: date-time

          - `Optional<List<BetaContainerSkill>> skills`

            Skills loaded in the container

            - `Type type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `ANTHROPIC("anthropic")`

              - `CUSTOM("custom")`

            - `String skillId`

              Skill ID

              minLength: 1, maxLength: 64

            - `String version`

              The resolved version: a skill version ID for custom skills.

              minLength: 1, maxLength: 64

        - `List<BetaContentBlock> content`

          Content generated by the model.

          This is an array of content blocks, each of which has a `type` that determines its shape.

          Example:

          ```json
          [{"type": "text", "text": "Hi, I'm Claude."}]
          ```

          If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

          For example, if the input `messages` were:

          ```json
          [
            {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
            {"role": "assistant", "content": "The best answer is ("}
          ]
          ```

          Then the response `content` might be:

          ```json
          [{"type": "text", "text": "B)"}]
          ```

          - `class BetaTextBlock`

            - `JsonValue type = "text"`

            - `Optional<List<BetaTextCitation>> citations`

              Citations supporting the text block.

              The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

              - `class BetaCitationCharLocation`

                - `JsonValue type = "char_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endCharIndex`

                - `Optional<String> fileId`

                - `long startCharIndex`

                  minimum: 0

              - `class BetaCitationPageLocation`

                - `JsonValue type = "page_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endPageNumber`

                - `Optional<String> fileId`

                - `long startPageNumber`

                  minimum: 1

              - `class BetaCitationContentBlockLocation`

                - `JsonValue type = "content_block_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `Optional<String> fileId`

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `class BetaCitationsWebSearchResultLocation`

                - `JsonValue type = "web_search_result_location"`

                - `String citedText`

                - `String encryptedIndex`

                - `Optional<String> title`

                  maxLength: 512

                - `String url`

              - `class BetaCitationSearchResultLocation`

                - `JsonValue type = "search_result_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `long searchResultIndex`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `String source`

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `Optional<String> title`

            - `String text`

          - `class BetaThinkingBlock`

            - `JsonValue type = "thinking"`

            - `String signature`

              A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

              This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

            - `String thinking`

              The text of Claude's thinking process for this block.

          - `class BetaRedactedThinkingBlock`

            - `JsonValue type = "redacted_thinking"`

            - `String data`

              The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

              Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java#redacted-thinking-blocks) for details.

          - `class BetaToolUseBlock`

            - `JsonValue type = "tool_use"`

            - `String id`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input input`

            - `String name`

              minLength: 1

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

                - `JsonValue type = "direct"`

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `JsonValue type = "code_execution_20250825"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `class BetaServerToolCaller20260120`

                - `JsonValue type = "code_execution_20260120"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<String> toolsetName`

              For a toolset member tool_use, the toolset family.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class BetaServerToolUseBlock`

            - `JsonValue type = "server_tool_use"`

            - `String id`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Input input`

            - `Name name`

              - `ADVISOR("advisor")`

              - `WEB_SEARCH("web_search")`

              - `WEB_FETCH("web_fetch")`

              - `CODE_EXECUTION("code_execution")`

              - `BASH_CODE_EXECUTION("bash_code_execution")`

              - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

              - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

              - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaWebSearchToolResultBlock`

            - `JsonValue type = "web_search_tool_result"`

            - `BetaWebSearchToolResultBlockContent content`

              - `class BetaWebSearchToolResultError`

                - `JsonValue type = "web_search_tool_result_error"`

                - `BetaWebSearchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `QUERY_TOO_LONG("query_too_long")`

                  - `REQUEST_TOO_LARGE("request_too_large")`

              - `List<BetaWebSearchResultBlock>`

                - `JsonValue type = "web_search_result"`

                - `String encryptedContent`

                - `Optional<String> pageAge`

                - `String title`

                - `String url`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaWebFetchToolResultBlock`

            - `JsonValue type = "web_fetch_tool_result"`

            - `Content content`

              - `class BetaWebFetchToolResultErrorBlock`

                - `JsonValue type = "web_fetch_tool_result_error"`

                - `BetaWebFetchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `URL_TOO_LONG("url_too_long")`

                  - `URL_NOT_ALLOWED("url_not_allowed")`

                  - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

                  - `URL_NOT_ACCESSIBLE("url_not_accessible")`

                  - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `UNAVAILABLE("unavailable")`

                  - `CONTENT_TOO_LARGE("content_too_large")`

              - `class BetaWebFetchBlock`

                - `JsonValue type = "web_fetch_result"`

                - `BetaDocumentBlock content`

                  - `JsonValue type = "document"`

                  - `Optional<BetaCitationConfig> citations`

                    Citation configuration for the document

                    - `boolean enabled`

                  - `Source source`

                    - `class BetaBase64PdfSource`

                      - `JsonValue type = "base64"`

                      - `String data`

                        format: byte

                      - `JsonValue mediaType = "application/pdf"`

                    - `class BetaPlainTextSource`

                      - `JsonValue type = "text"`

                      - `String data`

                      - `JsonValue mediaType = "text/plain"`

                  - `Optional<String> title`

                    The title of the document

                - `Optional<String> retrievedAt`

                  ISO 8601 timestamp when the content was retrieved

                - `String url`

                  Fetched content URL

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<Caller> caller`

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaAdvisorToolResultBlock`

            - `JsonValue type = "advisor_tool_result"`

            - `Content content`

              - `class BetaAdvisorToolResultError`

                - `JsonValue type = "advisor_tool_result_error"`

                - `ErrorCode errorCode`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `PROMPT_TOO_LONG("prompt_too_long")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `OVERLOADED("overloaded")`

                  - `UNAVAILABLE("unavailable")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `MODEL_NOT_FOUND("model_not_found")`

              - `class BetaAdvisorResultBlock`

                - `JsonValue type = "advisor_result"`

                - `Optional<String> stopReason`

                  The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`). `max_tokens` indicates the advisor's output was truncated at the tool's `max_tokens` value or the advisor model's policy cap.

                - `String text`

              - `class BetaAdvisorRedactedResultBlock`

                - `JsonValue type = "advisor_redacted_result"`

                - `String encryptedContent`

                  Opaque blob containing the advisor's output. Round-trip verbatim; do not inspect or modify.

                - `Optional<String> stopReason`

                  The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`).

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaCodeExecutionToolResultBlock`

            - `JsonValue type = "code_execution_tool_result"`

            - `BetaCodeExecutionToolResultBlockContent content`

              - `class BetaCodeExecutionToolResultError`

                - `JsonValue type = "code_execution_tool_result_error"`

                - `BetaCodeExecutionToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `class BetaCodeExecutionResultBlock`

                - `JsonValue type = "code_execution_result"`

                - `List<BetaCodeExecutionOutputBlock> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

              - `class BetaEncryptedCodeExecutionResultBlock`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

                The API returns this block in place of `code_execution_result` when the code called the web search tool.

                See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=java) to learn more about programmatic tool calling.

                - `JsonValue type = "encrypted_code_execution_result"`

                - `List<BetaCodeExecutionOutputBlock> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `String encryptedStdout`

                - `long returnCode`

                - `String stderr`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaBashCodeExecutionToolResultBlock`

            - `JsonValue type = "bash_code_execution_tool_result"`

            - `Content content`

              - `class BetaBashCodeExecutionToolResultError`

                - `JsonValue type = "bash_code_execution_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

              - `class BetaBashCodeExecutionResultBlock`

                - `JsonValue type = "bash_code_execution_result"`

                - `List<BetaBashCodeExecutionOutputBlock> content`

                  - `JsonValue type = "bash_code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaTextEditorCodeExecutionToolResultBlock`

            - `JsonValue type = "text_editor_code_execution_tool_result"`

            - `Content content`

              - `class BetaTextEditorCodeExecutionToolResultError`

                - `JsonValue type = "text_editor_code_execution_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `FILE_NOT_FOUND("file_not_found")`

                - `Optional<String> errorMessage`

              - `class BetaTextEditorCodeExecutionViewResultBlock`

                - `JsonValue type = "text_editor_code_execution_view_result"`

                - `String content`

                - `FileType fileType`

                  - `TEXT("text")`

                  - `IMAGE("image")`

                  - `PDF("pdf")`

                - `Optional<Long> numLines`

                - `Optional<Long> startLine`

                - `Optional<Long> totalLines`

              - `class BetaTextEditorCodeExecutionCreateResultBlock`

                - `JsonValue type = "text_editor_code_execution_create_result"`

                - `boolean isFileUpdate`

              - `class BetaTextEditorCodeExecutionStrReplaceResultBlock`

                - `JsonValue type = "text_editor_code_execution_str_replace_result"`

                - `Optional<List<String>> lines`

                - `Optional<Long> newLines`

                - `Optional<Long> newStart`

                - `Optional<Long> oldLines`

                - `Optional<Long> oldStart`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaToolSearchToolResultBlock`

            - `JsonValue type = "tool_search_tool_result"`

            - `Content content`

              - `class BetaToolSearchToolResultError`

                - `JsonValue type = "tool_search_tool_result_error"`

                - `ErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `Optional<String> errorMessage`

              - `class BetaToolSearchToolSearchResultBlock`

                - `JsonValue type = "tool_search_tool_search_result"`

                - `List<BetaToolReferenceBlock> toolReferences`

                  - `JsonValue type = "tool_reference"`

                  - `String toolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaMcpToolUseBlock`

            - `JsonValue type = "mcp_tool_use"`

            - `String id`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input input`

            - `String name`

              The name of the MCP tool

            - `String serverName`

              The name of the MCP server

          - `class BetaMcpToolResultBlock`

            - `JsonValue type = "mcp_tool_result"`

            - `Content content`

              - `String`

              - `List<BetaMcpToolResultContent>`

                - `class BetaTextBlock`

                - `class BetaMcpToolResultImageBlock`

                  An image that an MCP tool returned. A `text` block takes the place of an image that is left out.

                  - `JsonValue type = "image"`

                  - `Source source`

                    The image's media type and base64 data.

                    - `class BetaBase64ImageSource`

                      - `JsonValue type = "base64"`

                      - `String data`

                        format: byte

                      - `MediaType mediaType`

                        - `IMAGE_JPEG("image/jpeg")`

                        - `IMAGE_PNG("image/png")`

                        - `IMAGE_GIF("image/gif")`

                        - `IMAGE_WEBP("image/webp")`

            - `boolean isError`

            - `String toolUseId`

              pattern: ^[a-zA-Z0-9_-]+$

          - `class BetaContainerUploadBlock`

            Response model for a file uploaded to the container.

            - `JsonValue type = "container_upload"`

            - `String fileId`

          - `class BetaCompactionBlock`

            A summary that stands in for the messages it summarizes.

            A block that carries a `signature` (the compact-2026-09-04 beta) never has
            null content. A block without a `signature` has null content when no
            summary was produced. A block with null content can be sent back as
            returned, and the server ignores it.

            - `JsonValue type = "compaction"`

            - `Optional<String> content`

              The summary text, or null when no summary was produced. Never null on a block that carries a `signature`.

            - `Optional<String> encryptedContent`

              Opaque metadata from prior compaction, to be round-tripped verbatim

            - `Optional<String> signature`

              Signature over the summary, to be sent back with the block verbatim

            - `Optional<List<ToolChange>> toolChanges`

              Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that take the request's `tools` to the tool set in effect when the summarized messages end. Absent, never `[]`, when those messages held no tool block or the server did not record the changes. The request's `tools` then apply after the summary, and a caller that still needs the changes sends them itself in a `role: "system"` message after the block. Send the block back unchanged. `null` and `[]` sent back mean absent.

              - `class BetaResponseToolAdditionBlock`

                An entry of a `compaction` block's `tool_changes`: a tool the
                compacted range made available, as a reference to a `tools` entry or
                MCP toolset, or as the tool definition in effect at the end of the
                range, by value. Send it back unchanged.

                - `JsonValue type = "tool_addition"`

                - `Tool tool`

                  The tool made available: a reference to a `tools` entry or MCP toolset, or a `tool_definition` carrying the definition by value.

                  - `class BetaResponseToolChangeToolReference`

                    Reference to a single tool, by the name the model uses to call it, as
                    a `compaction` block's `tool_changes` entry reports it: a tool
                    declared in `tools` or defined by an earlier `tool_addition` block.
                    Send it back unchanged with the block.

                    - `JsonValue type = "tool_reference"`

                    - `String name`

                  - `class BetaResponseToolChangeMcpToolReference`

                    Reference to a single MCP tool, by its server and its name on that
                    server, as a `compaction` block's `tool_changes` entry reports it.
                    Send it back unchanged with the block.

                    - `JsonValue type = "mcp_tool_reference"`

                    - `String name`

                    - `String serverName`

                  - `class BetaResponseToolChangeMcpToolsetReference`

                    Reference to every tool in the named MCP server's toolset, as a
                    `compaction` block's `tool_changes` entry reports it. Send it back
                    unchanged with the block.

                    - `JsonValue type = "mcp_toolset_reference"`

                    - `String serverName`

                  - `class BetaToolChangeToolDefinition`

                    A tool defined by value, as a `compaction` block's `tool_changes` entry
                    reports it: `definition` is the tool's definition as it was sent, in the
                    form of a `tools` entry, without `cache_control`. Send it back unchanged
                    with the block.

                    - `JsonValue type = "tool_definition"`

                    - `BetaResponseToolUnion definition`

                      - `class BetaResponseTool`

                        A custom tool definition, as sent.

                        - `Optional<Type> type`

                        - `BetaResponseToolInputSchema inputSchema`

                          [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                          This defines the shape of the `input` that your tool accepts and that the model will produce.

                          - `JsonValue type = "object"`

                          - `Optional<Properties> properties`

                          - `Optional<List<String>> required`

                        - `String name`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                          minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<String> description`

                          Description of what this tool does.

                          Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                        - `Optional<Boolean> eagerInputStreaming`

                          Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolBash20241022`

                        - `JsonValue type = "bash_20241022"`

                        - `JsonValue name = "bash"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                          - `JsonValue type = "ephemeral"`

                          - `Optional<Ttl> ttl`

                            The time-to-live for the cache control breakpoint.

                            This may be one the following values:

                            - `5m`: 5 minutes
                            - `1h`: 1 hour

                            Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                            - `TTL_5M("5m")`

                            - `TTL_1H("1h")`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolBash20250124`

                        - `JsonValue type = "bash_20250124"`

                        - `JsonValue name = "bash"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20250522`

                        - `JsonValue type = "code_execution_20250522"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20250825`

                        - `JsonValue type = "code_execution_20250825"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20260120`

                        A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                        REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                        See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

                        - `JsonValue type = "code_execution_20260120"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaCodeExecutionTool20260521`

                        Code execution tool with REPL state persistence.

                        - `JsonValue type = "code_execution_20260521"`

                        - `JsonValue name = "code_execution"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaBrowserToolset20260801`

                        The browser toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the browser tool family. The model is served
                        the family's tool with any members disabled via `configs` removed
                        from its schema.

                        - `JsonValue type = "browser_toolset_20260801"`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaBrowserToolsetConfigs> configs`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Optional<BetaBrowserTypeConfig> type`

                            `type`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserCloseTabConfig> closeTab`

                            `close_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserDoubleClickConfig> doubleClick`

                            `double_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFileUploadConfig> fileUpload`

                            `file_upload`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFindConfig> find`

                            `find`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserFormInputConfig> formInput`

                            `form_input`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserGetPageTextConfig> getPageText`

                            `get_page_text`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserHoldKeyConfig> holdKey`

                            `hold_key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserHoverConfig> hover`

                            `hover`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserJavascriptExecConfig> javascriptExec`

                            `javascript_exec`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserKeyConfig> key`

                            `key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftClickConfig> leftClick`

                            `left_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftClickDragConfig> leftClickDrag`

                            `left_click_drag`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftMouseDownConfig> leftMouseDown`

                            `left_mouse_down`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserLeftMouseUpConfig> leftMouseUp`

                            `left_mouse_up`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserListTabsConfig> listTabs`

                            `list_tabs`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserMiddleClickConfig> middleClick`

                            `middle_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserMouseMoveConfig> mouseMove`

                            `mouse_move`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserNavigateConfig> navigate`

                            `navigate`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserNewTabConfig> newTab`

                            `new_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadConsoleConfig> readConsole`

                            `read_console`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadNetworkConfig> readNetwork`

                            `read_network`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserReadPageConfig> readPage`

                            `read_page`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserRightClickConfig> rightClick`

                            `right_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScreenshotConfig> screenshot`

                            `screenshot`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScrollConfig> scroll`

                            `scroll`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserScrollToConfig> scrollTo`

                            `scroll_to`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserSwitchTabConfig> switchTab`

                            `switch_tab`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserTripleClickConfig> tripleClick`

                            `triple_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserWaitConfig> wait`

                            `wait`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaBrowserZoomConfig> zoom`

                            `zoom`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `class BetaToolComputerUse20241022`

                        - `JsonValue type = "computer_20241022"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaMemoryTool20250818`

                        - `JsonValue type = "memory_20250818"`

                        - `JsonValue name = "memory"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolComputerUse20250124`

                        - `JsonValue type = "computer_20250124"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20241022`

                        - `JsonValue type = "text_editor_20241022"`

                        - `JsonValue name = "str_replace_editor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolComputerUse20251124`

                        - `JsonValue type = "computer_20251124"`

                        - `long displayHeightPx`

                          The height of the display in pixels.

                          minimum: 1

                        - `long displayWidthPx`

                          The width of the display in pixels.

                          minimum: 1

                        - `JsonValue name = "computer"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> displayNumber`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `Optional<Boolean> enableZoom`

                          Whether to enable an action to take a zoomed-in screenshot of the screen.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaComputerToolset20260801`

                        The computer toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the computer tool family. The model is
                        served the family's tool with any members disabled via `configs`
                        removed from its schema. Every member is enabled by default, zoom
                        included. The single-tool options `display_number` and
                        `enable_zoom` are not fields of a toolset entry — it carries only
                        `type`, `configs`, and `cache_control`; zoom is controlled
                        via `configs.zoom.enabled`.

                        - `JsonValue type = "computer_toolset_20260801"`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaComputerToolsetConfigs> configs`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Optional<BetaComputerTypeConfig> type`

                            `type`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerCursorPositionConfig> cursorPosition`

                            `cursor_position`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerDoubleClickConfig> doubleClick`

                            `double_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerHoldKeyConfig> holdKey`

                            `hold_key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerKeyConfig> key`

                            `key`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftClickConfig> leftClick`

                            `left_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftClickDragConfig> leftClickDrag`

                            `left_click_drag`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftMouseDownConfig> leftMouseDown`

                            `left_mouse_down`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerLeftMouseUpConfig> leftMouseUp`

                            `left_mouse_up`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerMiddleClickConfig> middleClick`

                            `middle_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerMouseMoveConfig> mouseMove`

                            `mouse_move`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerRightClickConfig> rightClick`

                            `right_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerScreenshotConfig> screenshot`

                            `screenshot`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerScrollConfig> scroll`

                            `scroll`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerTripleClickConfig> tripleClick`

                            `triple_click`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerWaitConfig> wait`

                            `wait`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Optional<BetaComputerZoomConfig> zoom`

                            `zoom`'s config overrides.

                            - `Optional<Boolean> deferLoading`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Optional<Boolean> enabled`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `class BetaToolTextEditor20250124`

                        - `JsonValue type = "text_editor_20250124"`

                        - `JsonValue name = "str_replace_editor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20250429`

                        - `JsonValue type = "text_editor_20250429"`

                        - `JsonValue name = "str_replace_based_edit_tool"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolTextEditor20250728`

                        - `JsonValue type = "text_editor_20250728"`

                        - `JsonValue name = "str_replace_based_edit_tool"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<List<InputExample>> inputExamples`

                        - `Optional<Long> maxCharacters`

                          Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaWebSearchTool20250305`

                        - `JsonValue type = "web_search_20250305"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                          - `JsonValue type = "approximate"`

                          - `Optional<String> city`

                            The city of the user.

                            minLength: 1, maxLength: 255

                          - `Optional<String> country`

                            The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                            minLength: 2, maxLength: 2

                          - `Optional<String> region`

                            The region of the user.

                            minLength: 1, maxLength: 255

                          - `Optional<String> timezone`

                            The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                            minLength: 1, maxLength: 255

                      - `class BetaWebFetchTool20250910`

                        - `JsonValue type = "web_fetch_20250910"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                          - `Optional<Boolean> enabled`

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                          - `Optional<ClientToolResults> clientToolResults`

                            Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                              - `JsonValue type = "all"`

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                              - `JsonValue type = "none"`

                            - `class BetaWebFetchUrlSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                              - `JsonValue type = "only"`

                              - `List<BetaWebFetchUrlSourceToolReference> tools`

                                - `JsonValue type = "tool_reference"`

                                - `String name`

                            - `class BetaWebFetchUrlSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                              - `JsonValue type = "except"`

                              - `List<BetaWebFetchUrlSourceToolReference> tools`

                                - `JsonValue type = "tool_reference"`

                                - `String name`

                          - `Optional<ServerToolResults> serverToolResults`

                            Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                            - `class BetaWebFetchUrlSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                            - `class BetaWebFetchUrlSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                          - `Optional<UserInput> userInput`

                            Whether URLs in user messages are fetchable: "all" or "none".

                            - `class BetaWebFetchUrlSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `class BetaWebFetchUrlSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                      - `class BetaWebSearchTool20260209`

                        - `JsonValue type = "web_search_20260209"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `class BetaWebFetchTool20260209`

                        - `JsonValue type = "web_fetch_20260209"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `class BetaWebFetchTool20260309`

                        Web fetch tool with use_cache parameter for bypassing cached content.

                        - `JsonValue type = "web_fetch_20260309"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `Optional<Boolean> useCache`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `class BetaWebSearchTool20260318`

                        - `JsonValue type = "web_search_20260318"`

                        - `JsonValue name = "web_search"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `Optional<List<String>> blockedDomains`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<ResponseInclusion> responseInclusion`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `FULL("full")`

                          - `EXCLUDED("excluded")`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaUserLocation> userLocation`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `class BetaWebFetchTool20260318`

                        - `JsonValue type = "web_fetch_20260318"`

                        - `JsonValue name = "web_fetch"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<List<String>> allowedDomains`

                          List of domains to allow fetching from

                        - `Optional<List<String>> blockedDomains`

                          List of domains to block fetching from

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCitationsConfigParam> citations`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxContentTokens`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<ResponseInclusion> responseInclusion`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `FULL("full")`

                          - `EXCLUDED("excluded")`

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                        - `Optional<BetaWebFetchUrlSources> urlSources`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `Optional<Boolean> useCache`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `class BetaAdvisorTool20260301`

                        - `JsonValue type = "advisor_20260301"`

                        - `Model model`

                          The model that will complete your prompt.

                          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                          - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

                            Built for the most ambitious work in coding, enterprise workflows, and the sciences

                          - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

                            Built for the most demanding cybersecurity and life sciences research, available through verification programs

                          - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

                            Fastest model for high-volume, real-time tasks

                          - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

                            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                          - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

                            Our most capable model for cybersecurity and biology research, available through trusted access programs

                          - `CLAUDE_SONNET_5("claude-sonnet-5")`

                            Efficient model for coding and agents

                          - `CLAUDE_FABLE_5("claude-fable-5")`

                            Next generation of intelligence for the hardest knowledge work and coding problems

                          - `CLAUDE_MYTHOS_5("claude-mythos-5")`

                            Most capable model for cybersecurity and biology research

                          - `CLAUDE_OPUS_5("claude-opus-5")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

                            Best combination of speed and intelligence

                          - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

                          - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

                          - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                          - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                        - `JsonValue name = "advisor"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<BetaCacheControlEphemeral> caching`

                          Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Long> maxTokens`

                          Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                          minimum: 1024

                        - `Optional<Long> maxUses`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolSearchToolBm25_20251119`

                        - `Type type`

                          - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

                          - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                        - `JsonValue name = "tool_search_tool_bm25"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaToolSearchToolRegex20251119`

                        - `Type type`

                          - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

                          - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                        - `JsonValue name = "tool_search_tool_regex"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<List<AllowedCaller>> allowedCallers`

                          - `DIRECT("direct")`

                          - `CODE_EXECUTION_20250825("code_execution_20250825")`

                          - `CODE_EXECUTION_20260120("code_execution_20260120")`

                          - `CODE_EXECUTION_20260521("code_execution_20260521")`

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Boolean> deferLoading`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Optional<Boolean> strict`

                          When true, guarantees schema validation on tool names and inputs

                      - `class BetaMcpToolset`

                        Configuration for a group of tools from an MCP server.

                        Allows configuring enabled status and defer_loading for all tools
                        from an MCP server, with optional per-tool overrides.

                        - `JsonValue type = "mcp_toolset"`

                        - `String mcpServerName`

                          Name of the MCP server to configure tools for

                          minLength: 1, maxLength: 255

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Configs> configs`

                          Configuration overrides for specific tools, keyed by tool name

                          - `Optional<Boolean> deferLoading`

                          - `Optional<Boolean> enabled`

                        - `Optional<BetaMcpToolDefaultConfig> defaultConfig`

                          Default configuration applied to all tools from this server

                          - `Optional<Boolean> deferLoading`

                          - `Optional<Boolean> enabled`

                        - `Optional<List<BetaMcpToolParam>> tools`

                          The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                          - `InputSchema inputSchema`

                            The tool's input schema as the MCP server lists it, verbatim.

                          - `String name`

                            The tool's name as the MCP server lists it (not prefixed with the server name).

                            minLength: 1

                          - `Optional<String> description`

                            The tool's description as the MCP server lists it.

                      - `class BetaWaitTool20261101`

                        The tool that the model calls when it has nothing to do until a running
                        tool call has a result.

                        Declare it from the first request of a conversation, so that `tools` does not
                        change midway. A request must declare it once `messages` holds a `tool_result`
                        whose `status` is `running`, or a later result for the same call.

                        The API does not wait. After a `wait` call, send your next request when a
                        result is ready, or when any `timeout_seconds` in the `wait` call's input or
                        your `max_wait_seconds` has passed. In that request, answer the `wait` call
                        with a `tool_result` of its own, and send each ready result as a `tool_result`
                        with the `tool_use_id` of the call that it belongs to.

                        - `JsonValue type = "wait_20261101"`

                        - `JsonValue name = "wait"`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `Optional<BetaCacheControlEphemeral> cacheControl`

                          Create a cache control breakpoint at this content block.

                        - `Optional<Long> maxWaitSeconds`

                          The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                          minimum: 1, maximum: 86400

              - `class BetaResponseToolRemovalBlock`

                An entry of a `compaction` block's `tool_changes`: a tool of the
                request's `tools` (or an MCP tool or toolset) that the compacted range
                withdrew. Send it back unchanged.

                - `JsonValue type = "tool_removal"`

                - `Tool tool`

                  A reference to the withdrawn `tools` entry, MCP tool or MCP toolset.

                  - `class BetaResponseToolChangeToolReference`

                    Reference to a single tool, by the name the model uses to call it, as
                    a `compaction` block's `tool_changes` entry reports it: a tool
                    declared in `tools` or defined by an earlier `tool_addition` block.
                    Send it back unchanged with the block.

                  - `class BetaResponseToolChangeMcpToolReference`

                    Reference to a single MCP tool, by its server and its name on that
                    server, as a `compaction` block's `tool_changes` entry reports it.
                    Send it back unchanged with the block.

                  - `class BetaResponseToolChangeMcpToolsetReference`

                    Reference to every tool in the named MCP server's toolset, as a
                    `compaction` block's `tool_changes` entry reports it. Send it back
                    unchanged with the block.

          - `class BetaFallbackBlock`

            Marks the point in `content` where one model's output gives way to the next.

            One block appears per hop where a preceding model actually ran this turn and
            declined. A turn where no preceding model ran and declined has no such
            boundary and carries no block — the signal for whether a fallback model
            served the response is the presence of a `fallback_message` entry in
            `usage.iterations`, not this block.

            The block is treated like a server-tool content block for streaming: it
            arrives via the standard `content_block_start` / `content_block_stop`
            pair and carries no deltas.

            - `JsonValue type = "fallback"`

            - `BetaFallbackInfo from`

              The model whose output ends at this point — the model that declined at this hop. When the declining hop is the requested model, its `model` echoes the top-level `model` string the caller sent (alias or canonical); when the declining hop is a fallback model, its `model` is that model's canonical id.

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `BetaFallbackInfo to`

              The fallback model producing the content that follows this block. Its `model` is always the canonical id.

            - `BetaFallbackRefusalTrigger trigger`

              What caused the `from` model to hand over at this hop.

              - `JsonValue type = "refusal"`

              - `Optional<Category> category`

                The policy category that triggered the `from` model's refusal at this hop. `null` when the refusal doesn't map to a named category. Same vocabulary as `stop_details.category`.

                - `CYBER("cyber")`

                  The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

                - `BIO("bio")`

                  The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

                - `FRONTIER_LLM("frontier_llm")`

                  The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

                - `REASONING_EXTRACTION("reasoning_extraction")`

                  The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

                - `GENERAL_HARMS("general_harms")`

                  The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

                - `CRYPTANALYSIS("cryptanalysis")`

                  The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

          - `class BetaMcpToolListingBlock`

            The tool listing the server fetched from an MCP server while producing
            this response. Send the assistant message back unchanged, this block
            included, so later requests use this listing instead of asking the MCP
            server again.

            - `JsonValue type = "mcp_tool_listing"`

            - `String mcpServerName`

            - `List<BetaMcpTool> tools`

              - `InputSchema inputSchema`

              - `String name`

              - `Optional<String> description`

        - `Optional<BetaContextManagementResponse> contextManagement`

          Context management response.

          Information about context management strategies applied during the request.

          - `List<AppliedEdit> appliedEdits`

            List of context management edits that were applied.

            - `class BetaClearToolUses20250919EditResponse`

              - `JsonValue type = "clear_tool_uses_20250919"`

                The type of context management edit applied.

              - `long clearedInputTokens`

                Number of input tokens cleared by this edit.

                minimum: 0

              - `long clearedToolUses`

                Number of tool uses that were cleared.

                minimum: 0

            - `class BetaClearThinking20251015EditResponse`

              - `JsonValue type = "clear_thinking_20251015"`

                The type of context management edit applied.

              - `long clearedInputTokens`

                Number of input tokens cleared by this edit.

                minimum: 0

              - `long clearedThinkingTurns`

                Number of thinking turns that were cleared.

                minimum: 0

        - `Optional<BetaDiagnostics> diagnostics`

          Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

          - `Optional<BetaCacheMissReason> cacheMissReason`

            Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

            - `class BetaCacheMissModelChanged`

              A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "model_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissSystemChanged`

              A `cache_miss_reason` for a request whose `system` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "system_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissToolsChanged`

              A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "tools_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissMessagesChanged`

              A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "messages_changed"`

              - `long cacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class BetaCacheMissPreviousMessageNotFound`

              A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

              This doesn't mean that this request changed.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "previous_message_not_found"`

            - `class BetaCacheMissUnavailable`

              A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

              This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonValue type = "unavailable"`

        - `Model model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `JsonValue role = "assistant"`

          Conversational role of the generated message.

          This will always be `"assistant"`.

        - `Optional<BetaStopDetails> stopDetails`

          Structured information about why model output stopped.

          This is `null` when the `stop_reason` has no additional detail to report.

          - `class BetaRefusalStopDetails`

            Structured information about a refusal.

            - `JsonValue type = "refusal"`

            - `Optional<Category> category`

              The policy category that triggered the refusal.

              `null` when the refusal doesn't map to a named category.

              - `CYBER("cyber")`

                The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

              - `BIO("bio")`

                The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

              - `FRONTIER_LLM("frontier_llm")`

                The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

              - `REASONING_EXTRACTION("reasoning_extraction")`

                The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

              - `GENERAL_HARMS("general_harms")`

                The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

              - `CRYPTANALYSIS("cryptanalysis")`

                The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

            - `Optional<String> explanation`

              Human-readable explanation of the refusal.

              This text is not guaranteed to be stable. `null` when no explanation is available for the category.

            - `Optional<String> fallbackCreditToken`

              Opaque code that refunds the cache-miss cost when retrying this refused
              request on the fallback model. Pass it as `fallback_credit_token` on the
              retry request. Expires 5 minutes after the refusal.

              The retry is sent either with the same request body (`system`, `messages`,
              `tools`, and other render-shaping fields), or with the same body plus one
              appended `assistant` message whose content is the partial text (with any
              trailing whitespace stripped from the final text block) and paired
              server-tool blocks from this refusal — which also authorizes that
              appended turn as an assistant-prefill continuation on models that otherwise
              disallow prefill. A token minted mid-server-tool-loop whose partial content
              was continuable may only be redeemed the second way — if a same-body retry
              is rejected with a 400 saying the token must be redeemed by continuing the
              partial response, retry the second way instead. Either way: same workspace,
              same platform; a mismatch is a 400. Resending a token for an already-warm
              prefix is permitted but yields no additional credit.

              `null` when the refused model isn't eligible for a fallback credit.

            - `Optional<Boolean> fallbackHasPrefillClaim`

              Whether the accompanying `fallback_credit_token` may be redeemed with the
              appended-assistant retry form. Only set when `fallback_credit_token` is
              present.

              `true`: retry by resending the same request body plus one appended
              `assistant` message whose content is this response's `content` with any
              trailing whitespace stripped from the final text block and unpaired
              `tool_use` blocks omitted (the same appended-turn shape described on
              `fallback_credit_token`), with the token attached. `false`: retry by
              resending the original request body unchanged, with the token attached —
              the appended-assistant form is not available for this refusal (no
              continuable partial content, or the request uses `output_format` or a
              `tool_choice` that forces tool use). One exception: when the request used
              `output_format` or a forced `tool_choice` and the refusal arrived after
              server tools (including MCP connector tools) had already executed, the
              token may not be redeemable by either retry form; if the exact-body retry
              is then rejected with a 400 saying the token must be redeemed by
              continuing the partial response, discard the token and retry without it.

              Advisory: if an appended-assistant retry is rejected with a 400 despite
              `true`, fall back to resending the original request body with the token.

            - `Optional<String> recommendedModel`

              The server's suggested retry target for this refusal. Populated when a fallback attempt could not be made (the fallback model's rate limit was exhausted, or it was overloaded); names the fallback model the caller can retry directly. Null otherwise.

            - `Optional<BetaRefusalStopDetailsResumption> resumption`

              Whether another model can take over the turn with a token. `null` when the request does not enable `resumption`. When it is set, `fallback_credit_token` and `fallback_has_prefill_claim` are `null`.

              - `class BetaResumptionAvailableOnOtherModel`

                This refusal has a token for another model.

                - `JsonValue type = "available_on_other_model"`

                - `String token`

                  Opaque token that lets another model take over the turn. Send the request again with `model` set to a permitted fallback target of the model that refused, without `fallbacks`, and with `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token. To continue the turn, end `messages` in all of the complete blocks of the turn. To start again, send none of them. The token expires 5 minutes after the refusal.

              - `class BetaResumptionUnavailable`

                This stop has no token.

                - `JsonValue type = "unavailable"`

          - `class BetaPauseStopDetails`

            The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.

            - `JsonValue type = "pause_turn"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

              - `class BetaResumptionAvailable`

                This stop has a token.

                - `JsonValue type = "available"`

                - `String token`

                  Opaque token that continues the turn. Send the request again with the response's content at the end of `messages` in an `assistant` message, and `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token.

                  Store the token and send it back unchanged, within 24 hours. It can be far larger than the rest of the response, and its size and encoding can change.

              - `class BetaResumptionUnavailable`

                This stop has no token.

          - `class BetaMaxTokensStopDetails`

            The response reached `max_tokens`.

            - `JsonValue type = "max_tokens"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

          - `class BetaServerTimeoutStopDetails`

            The response reached the server timeout.

            - `JsonValue type = "server_timeout"`

            - `BetaStopDetailsResumption resumption`

              Whether this stop has a token.

          - `class BetaEndTurnStopDetails`

            The model reached a natural stopping point.

            - `JsonValue type = "end_turn"`

          - `class BetaToolUseStopDetails`

            The model called one or more tools.

            - `JsonValue type = "tool_use"`

          - `class BetaStopSequenceStopDetails`

            The model wrote a stop sequence.

            - `JsonValue type = "stop_sequence"`

          - `class BetaCompactionStopDetails`

            The server compacted the conversation.

            - `JsonValue type = "compaction"`

          - `class BetaModelContextWindowExceededStopDetails`

            The turn filled the model's context window.

            - `JsonValue type = "model_context_window_exceeded"`

          - `class BetaSchemaEnforcementFailedStopDetails`

            The model's output didn't match your schema.

            - `JsonValue type = "schema_enforcement_failed"`

        - `Optional<BetaStopReason> stopReason`

          The reason the response stopped.

          Possible values:

          * `"end_turn"`: The model reached a natural stopping point.
          * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
          * `"stop_sequence"`: The model generated one of your `stop_sequences`.
          * `"tool_use"`: The model called one or more tools.
          * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
          * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
          * `"model_context_window_exceeded"`: The model reached its context window limit.
          * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

          This value is null only in the `message_start` event of a streaming response.

          - `END_TURN("end_turn")`

          - `MAX_TOKENS("max_tokens")`

          - `STOP_SEQUENCE("stop_sequence")`

          - `TOOL_USE("tool_use")`

          - `PAUSE_TURN("pause_turn")`

          - `SERVER_TIMEOUT("server_timeout")`

          - `COMPACTION("compaction")`

          - `REFUSAL("refusal")`

          - `MODEL_CONTEXT_WINDOW_EXCEEDED("model_context_window_exceeded")`

          - `SCHEMA_ENFORCEMENT_FAILED("schema_enforcement_failed")`

        - `Optional<String> stopSequence`

          Which custom stop sequence was generated, if any.

          This value will be a non-null string if one of your custom stop sequences was generated.

        - `BetaUsage usage`

          Billing and rate-limit usage.

          Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

          Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

          For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

          Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

            - `long ephemeral1hInputTokens`

              The number of input tokens used to create the 1 hour cache entry.

              minimum: 0

            - `long ephemeral5mInputTokens`

              The number of input tokens used to create the 5 minute cache entry.

              minimum: 0

          - `Optional<Long> cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `Optional<Long> cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `Optional<BetaFallbackCreditUsage> fallbackCredit`

            Outcome of the `fallback_credit_token` presented on this request.

            Present on every response to a non-batch request that carried a
            `fallback_credit_token`, in either redemption mode; absent otherwise (batch
            items accept and ignore the token and carry no outcome object).

            - `Status status`

              Whether the fallback-credit reprice was applied to this response's billing.

              A union discriminated on `type`. `redeemed`: the retry is billed as if
              the conversation had been on the retry model all along — including when the
              resulting shift is zero because there was nothing to move. `not_applied`:
              no reprice was applied; the arm's `reason` says why.

              - `class BetaFallbackCreditRedeemed`

                The reprice was applied: the retry is billed as if the conversation
                had been on the retry model all along.

                - `JsonValue type = "redeemed"`

              - `class BetaFallbackCreditNotApplied`

                No reprice was applied; `reason` says why.

                - `JsonValue type = "not_applied"`

                - `Reason reason`

                  Why the reprice was not applied.

                  A closed enum; additions to the redemption-check vocabulary arrive as
                  deliberate schema updates.

                  - `BODY_MISMATCH("body_mismatch")`

                  - `CONTINUATION_EXCLUDED("continuation_excluded")`

                  - `CONTINUATION_ONLY("continuation_only")`

                  - `EXPIRED("expired")`

                  - `INVALID_TARGET_MODEL("invalid_target_model")`

                  - `NOT_ENABLED("not_enabled")`

                  - `REPRICE_UNAVAILABLE("reprice_unavailable")`

                  - `TEMPORARILY_UNAVAILABLE("temporarily_unavailable")`

                  - `VARIANT_FIELDS_PRESENT("variant_fields_present")`

                  - `WRONG_ORGANIZATION("wrong_organization")`

                  - `WRONG_PLATFORM("wrong_platform")`

                  - `WRONG_WORKSPACE("wrong_workspace")`

                - `Optional<List<String>> removeToRedeem`

                  Request fields to remove before retrying, so the retry can redeem this
                  token.

                  Present exactly when `reason` is `variant_fields_present` — never null,
                  never an empty array; absent otherwise. Fields are named only from your own request, and only after
                  the sealed variant hash matched. A served best-effort retry has already
                  been billed at normal price; nothing redeems retroactively, but a corrected
                  re-send inside the token's five-minute window can still redeem.

          - `Optional<String> inferenceGeo`

            The geographic region where inference was performed for this request.

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `Optional<List<Iteration>> iterations`

            Per-iteration token usage breakdown.

            Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

            - Calculate the context window size from the last `message` entry
            - Understand token accumulation across server-side tool use loops

            A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

            - `class BetaMessageIterationUsage`

              Token usage for a sampling iteration.

              - `JsonValue type = "message"`

                Usage for a sampling iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Optional<Model> model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaCompactionIterationUsage`

              Token usage for a compaction iteration.

              - `JsonValue type = "compaction"`

                Usage for a compaction iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaAdvisorMessageIterationUsage`

              Token usage for an advisor sub-inference iteration.

              - `JsonValue type = "advisor_message"`

                Usage for an advisor sub-inference iteration

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

            - `class BetaFallbackMessageIterationUsage`

              Token usage for the fallback-model attempt of a server-side fallback request.

              The terminal entry of a fallback-served turn: when a fallback hop's
              output is the returned message, the entry for the iteration that
              completed it carries this type in place of `message`. A declined hop
              and the serving hop's earlier tool-loop iterations produce `message`
              entries. Whether a fallback model served the response is signalled by
              the presence of this entry in `usage.iterations`.

              - `JsonValue type = "fallback_message"`

                Usage for the fallback-model attempt that served the response

              - `Optional<BetaCacheCreation> cacheCreation`

                Breakdown of cached tokens by TTL

              - `long cacheCreationInputTokens`

                The number of input tokens used to create the cache entry.

                minimum: 0

              - `long cacheReadInputTokens`

                The number of input tokens read from the cache.

                minimum: 0

              - `long inputTokens`

                The number of input tokens which were used.

                minimum: 0

              - `Model model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

              - `long outputTokens`

                The number of output tokens which were used.

                minimum: 0

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

          - `Optional<BetaOutputTokensDetails> outputTokensDetails`

            Breakdown of output tokens by category.

            `output_tokens` remains the inclusive, authoritative total used for billing.
            This object provides a read-only decomposition for observability — for example,
            how many of the billed output tokens were spent on internal reasoning that may
            have been summarized before being returned to you.

            - `long thinkingTokens`

              Number of output tokens the model generated as internal reasoning, including
              the thinking-block delimiter tokens.

              Reflects the raw reasoning the model produced, not the (possibly shorter)
              summarized thinking text returned in the response body. It may differ from the model's exact
              generation count by a small number of tokens. Always ≤ `output_tokens`;
              `output_tokens - thinking_tokens` approximates the non-reasoning output.

              minimum: 0

          - `Optional<BetaServerToolUsage> serverToolUse`

            The number of server tool requests.

            - `long webFetchRequests`

              The number of web fetch tool requests.

              minimum: 0

            - `long webSearchRequests`

              The number of web search tool requests.

              minimum: 0

          - `Optional<ServiceTier> serviceTier`

            If the request used the priority, standard, or batch tier.

            - `STANDARD("standard")`

            - `PRIORITY("priority")`

            - `BATCH("batch")`

          - `Optional<Speed> speed`

            The inference speed mode used for this request.

            - `STANDARD("standard")`

            - `FAST("fast")`

        - `Optional<List<BetaIncompleteContentBlock>> incompleteContent`

          The block that was left out of `content` because the response stopped before the block finished. `[]` when no block was left out or the block is not shown, and in `message_start`: a streaming client builds the list from the block that closes with `incomplete: true`. Do not send an item back in a request.

          - `class BetaIncompleteTextBlock`

            - `JsonValue type = "incomplete_text"`

            - `Optional<List<BetaTextCitation>> citations`

              - `class BetaCitationCharLocation`

              - `class BetaCitationPageLocation`

              - `class BetaCitationContentBlockLocation`

              - `class BetaCitationsWebSearchResultLocation`

              - `class BetaCitationSearchResultLocation`

            - `String text`

          - `class BetaIncompleteThinkingBlock`

            - `JsonValue type = "incomplete_thinking"`

            - `String thinking`

          - `class BetaIncompleteToolUseBlock`

            - `JsonValue type = "incomplete_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String toolUseId`

            - `Optional<String> toolsetName`

            - `Optional<BetaToolUseCaller> caller`

              Which party invoked the tool call: the model directly, or a server tool on its behalf.

              - `class BetaDirectCaller`

                Tool invocation directly from the model.

              - `class BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class BetaServerToolCaller20260120`

          - `class BetaIncompleteServerToolUseBlock`

            - `JsonValue type = "incomplete_server_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String toolUseId`

            - `Optional<BetaToolUseCaller> caller`

              Which party invoked the tool call: the model directly, or a server tool on its behalf.

          - `class BetaIncompleteMcpToolUseBlock`

            - `JsonValue type = "incomplete_mcp_tool_use"`

            - `String name`

            - `String partialJson`

              The input so far. It can be empty, and it can be invalid JSON.

            - `String serverName`

            - `String toolUseId`

        - `Optional<List<BetaInputTransformation>> inputTransformations`

          Changes the API made to the request's input before showing it to the model,
          and blocks that failed a binding check but were left unchanged: one entry per
          block, in request order. Two entry types today. `thinking_dropped` — a
          `thinking`, `redacted_thinking` or `connector_text` block from the request's
          `messages` that was removed from the prompt instead of being shown to the
          model because it failed a binding check. `thinking_mismatch_allowed` — a
          `thinking` or `redacted_thinking` block that failed the conversation check
          (the conversation before it differs from the one it was created in, or it
          carries no record of one on a model that requires it) and was shown to the
          model all the same, because that check is not enforced for this request.
          More entry types may be added over time; ignore types you do not recognize.

          Requires `anthropic-beta: thinking-binding-controls-2026-08-01`. Present on
          every such response from a model that supports extended thinking, as `[]`
          when there is no entry to report; without the beta, blocks are removed or
          left in place all the same but nothing is reported. Removed blocks contribute
          nothing to `usage.input_tokens`; blocks left in place count as sent. When
          streaming, the array is final in `message_start`; the final `message_delta`
          event carries it only when a server-side model fallback happened mid-stream,
          in which case it holds the serving model's entries and replaces the one in
          `message_start`.

          - `class BetaThinkingDroppedInputTransformation`

            - `JsonValue type = "thinking_dropped"`

              Always `thinking_dropped` for this entry type.

            - `String path`

              Where the removed block was in your request, as `messages.{i}.content.{j}`:
              `i` indexes the `messages` array you sent and `j` that message's `content`
              array — the same form error messages use.

            - `Reason reason`

              Which binding check removed the block: `model_binding_mismatch` — it was
              created by a model whose reasoning the requested model may not read;
              `prefix_binding_mismatch` — the conversation before it differs from the
              conversation it was created in (the rest of that turn's consecutive thinking
              blocks are removed with it, each with this reason);
              `organization_binding_mismatch` — it was created under a different
              organization (an Anthropic organization, AWS account or Google Cloud project)
              and this organization is not one of its additional organizations;
              `end_user_binding_mismatch` — it was created for a different end user, or
              was removed by the consumer-organization binding. A block that would fail
              several checks reports one reason, in this order of precedence:
              `organization_binding_mismatch`, `end_user_binding_mismatch`,
              `model_binding_mismatch`, `prefix_binding_mismatch`.

              - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

              - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

              - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

              - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

          - `class BetaThinkingMismatchAllowedInputTransformation`

            - `JsonValue type = "thinking_mismatch_allowed"`

              Always `thinking_mismatch_allowed` for this entry type.

            - `String path`

              Where the block is in your request, as `messages.{i}.content.{j}`:
              `i` indexes the `messages` array you sent and `j` that message's `content`
              array — the same form error messages use.

            - `Reason reason`

              Which binding check the block failed; the block was shown to the model all
              the same. Always `prefix_binding_mismatch` today — the conversation before
              the block differs from the conversation it was created in, or the block
              carries no record of one on a model that requires it. Were the check
              enforced for this request, the block would have been removed or the request
              rejected (`thinking.block_binding.prefix_mismatch_behavior`). A removal also
              takes the rest of that turn's consecutive thinking blocks, whereas here each
              block is checked on its own, so `thinking_mismatch_allowed` entries are a
              lower bound on what enforcement would remove.

              - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

              - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

              - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

              - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

    - `class BetaMessageBatchErroredResult`

      - `JsonValue type = "errored"`

      - `BetaErrorResponse error`

        - `JsonValue type = "error"`

        - `BetaError error`

          - `class BetaInvalidRequestError`

            - `JsonValue type = "invalid_request_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaAuthenticationError`

            - `JsonValue type = "authentication_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaBillingError`

            - `JsonValue type = "billing_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaPermissionError`

            - `JsonValue type = "permission_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaNotFoundError`

            - `JsonValue type = "not_found_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaRateLimitError`

            - `JsonValue type = "rate_limit_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaGatewayTimeoutError`

            - `JsonValue type = "timeout_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaApiError`

            - `JsonValue type = "api_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BetaOverloadedError`

            - `JsonValue type = "overloaded_error"`

              The broad category of the error.

            - `String message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `Optional<String> requestId`

    - `class BetaMessageBatchCanceledResult`

      - `JsonValue type = "canceled"`

    - `class BetaMessageBatchExpiredResult`

      - `JsonValue type = "expired"`

### Beta Message Batch Request Counts

- `class BetaMessageBatchRequestCounts`

  - `long canceled`

    Number of requests in the Message Batch that have been canceled.

    This is zero until processing of the entire Message Batch has ended.

  - `long errored`

    Number of requests in the Message Batch that encountered an error.

    This is zero until processing of the entire Message Batch has ended.

  - `long expired`

    Number of requests in the Message Batch that have expired.

    This is zero until processing of the entire Message Batch has ended.

  - `long processing`

    Number of requests in the Message Batch that are processing.

  - `long succeeded`

    Number of requests in the Message Batch that have completed successfully.

    This is zero until processing of the entire Message Batch has ended.

### Beta Message Batch Result

- `class BetaMessageBatchResult: union`

  Processing result for this request.

  Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

  - `class BetaMessageBatchSucceededResult`

    - `JsonValue type = "succeeded"`

    - `BetaMessage message`

      - `JsonValue type = "message"`

        Object type.

        For Messages, this is always `"message"`.

      - `String id`

        Unique object identifier.

        The format and length of IDs may change over time.

      - `Optional<BetaContainer> container`

        Information about the container used in this request.

        This will be non-null if a container tool (e.g. code execution) was used.

        - `String id`

          Identifier for the container used in this request

        - `OffsetDateTime expiresAt`

          The time at which the container will expire.

          format: date-time

        - `Optional<List<BetaContainerSkill>> skills`

          Skills loaded in the container

          - `Type type`

            Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

            - `ANTHROPIC("anthropic")`

            - `CUSTOM("custom")`

          - `String skillId`

            Skill ID

            minLength: 1, maxLength: 64

          - `String version`

            The resolved version: a skill version ID for custom skills.

            minLength: 1, maxLength: 64

      - `List<BetaContentBlock> content`

        Content generated by the model.

        This is an array of content blocks, each of which has a `type` that determines its shape.

        Example:

        ```json
        [{"type": "text", "text": "Hi, I'm Claude."}]
        ```

        If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

        For example, if the input `messages` were:

        ```json
        [
          {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
          {"role": "assistant", "content": "The best answer is ("}
        ]
        ```

        Then the response `content` might be:

        ```json
        [{"type": "text", "text": "B)"}]
        ```

        - `class BetaTextBlock`

          - `JsonValue type = "text"`

          - `Optional<List<BetaTextCitation>> citations`

            Citations supporting the text block.

            The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

            - `class BetaCitationCharLocation`

              - `JsonValue type = "char_location"`

              - `String citedText`

              - `long documentIndex`

                minimum: 0

              - `Optional<String> documentTitle`

              - `long endCharIndex`

              - `Optional<String> fileId`

              - `long startCharIndex`

                minimum: 0

            - `class BetaCitationPageLocation`

              - `JsonValue type = "page_location"`

              - `String citedText`

              - `long documentIndex`

                minimum: 0

              - `Optional<String> documentTitle`

              - `long endPageNumber`

              - `Optional<String> fileId`

              - `long startPageNumber`

                minimum: 1

            - `class BetaCitationContentBlockLocation`

              - `JsonValue type = "content_block_location"`

              - `String citedText`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `long documentIndex`

                minimum: 0

              - `Optional<String> documentTitle`

              - `long endBlockIndex`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `Optional<String> fileId`

              - `long startBlockIndex`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

            - `class BetaCitationsWebSearchResultLocation`

              - `JsonValue type = "web_search_result_location"`

              - `String citedText`

              - `String encryptedIndex`

              - `Optional<String> title`

                maxLength: 512

              - `String url`

            - `class BetaCitationSearchResultLocation`

              - `JsonValue type = "search_result_location"`

              - `String citedText`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `long endBlockIndex`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `long searchResultIndex`

                0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                Counted separately from `document_index`; server-side web search results are not included in this count.

                minimum: 0

              - `String source`

              - `long startBlockIndex`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

              - `Optional<String> title`

          - `String text`

        - `class BetaThinkingBlock`

          - `JsonValue type = "thinking"`

          - `String signature`

            A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

            This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

            See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

          - `String thinking`

            The text of Claude's thinking process for this block.

        - `class BetaRedactedThinkingBlock`

          - `JsonValue type = "redacted_thinking"`

          - `String data`

            The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

            Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

            See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java#redacted-thinking-blocks) for details.

        - `class BetaToolUseBlock`

          - `JsonValue type = "tool_use"`

          - `String id`

            pattern: ^[a-zA-Z0-9_-]+$

          - `Input input`

          - `String name`

            minLength: 1

          - `Optional<Caller> caller`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

              - `JsonValue type = "direct"`

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

              - `JsonValue type = "code_execution_20250825"`

              - `String toolId`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `class BetaServerToolCaller20260120`

              - `JsonValue type = "code_execution_20260120"`

              - `String toolId`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `Optional<String> toolsetName`

            For a toolset member tool_use, the toolset family.

            minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

        - `class BetaServerToolUseBlock`

          - `JsonValue type = "server_tool_use"`

          - `String id`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `Input input`

          - `Name name`

            - `ADVISOR("advisor")`

            - `WEB_SEARCH("web_search")`

            - `WEB_FETCH("web_fetch")`

            - `CODE_EXECUTION("code_execution")`

            - `BASH_CODE_EXECUTION("bash_code_execution")`

            - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

            - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

            - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

          - `Optional<Caller> caller`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaWebSearchToolResultBlock`

          - `JsonValue type = "web_search_tool_result"`

          - `BetaWebSearchToolResultBlockContent content`

            - `class BetaWebSearchToolResultError`

              - `JsonValue type = "web_search_tool_result_error"`

              - `BetaWebSearchToolResultErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `UNAVAILABLE("unavailable")`

                - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `QUERY_TOO_LONG("query_too_long")`

                - `REQUEST_TOO_LARGE("request_too_large")`

            - `List<BetaWebSearchResultBlock>`

              - `JsonValue type = "web_search_result"`

              - `String encryptedContent`

              - `Optional<String> pageAge`

              - `String title`

              - `String url`

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `Optional<Caller> caller`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaWebFetchToolResultBlock`

          - `JsonValue type = "web_fetch_tool_result"`

          - `Content content`

            - `class BetaWebFetchToolResultErrorBlock`

              - `JsonValue type = "web_fetch_tool_result_error"`

              - `BetaWebFetchToolResultErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `URL_TOO_LONG("url_too_long")`

                - `URL_NOT_ALLOWED("url_not_allowed")`

                - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

                - `URL_NOT_ACCESSIBLE("url_not_accessible")`

                - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                - `UNAVAILABLE("unavailable")`

                - `CONTENT_TOO_LARGE("content_too_large")`

            - `class BetaWebFetchBlock`

              - `JsonValue type = "web_fetch_result"`

              - `BetaDocumentBlock content`

                - `JsonValue type = "document"`

                - `Optional<BetaCitationConfig> citations`

                  Citation configuration for the document

                  - `boolean enabled`

                - `Source source`

                  - `class BetaBase64PdfSource`

                    - `JsonValue type = "base64"`

                    - `String data`

                      format: byte

                    - `JsonValue mediaType = "application/pdf"`

                  - `class BetaPlainTextSource`

                    - `JsonValue type = "text"`

                    - `String data`

                    - `JsonValue mediaType = "text/plain"`

                - `Optional<String> title`

                  The title of the document

              - `Optional<String> retrievedAt`

                ISO 8601 timestamp when the content was retrieved

              - `String url`

                Fetched content URL

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `Optional<Caller> caller`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaAdvisorToolResultBlock`

          - `JsonValue type = "advisor_tool_result"`

          - `Content content`

            - `class BetaAdvisorToolResultError`

              - `JsonValue type = "advisor_tool_result_error"`

              - `ErrorCode errorCode`

                - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                - `PROMPT_TOO_LONG("prompt_too_long")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `OVERLOADED("overloaded")`

                - `UNAVAILABLE("unavailable")`

                - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `MODEL_NOT_FOUND("model_not_found")`

            - `class BetaAdvisorResultBlock`

              - `JsonValue type = "advisor_result"`

              - `Optional<String> stopReason`

                The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`). `max_tokens` indicates the advisor's output was truncated at the tool's `max_tokens` value or the advisor model's policy cap.

              - `String text`

            - `class BetaAdvisorRedactedResultBlock`

              - `JsonValue type = "advisor_redacted_result"`

              - `String encryptedContent`

                Opaque blob containing the advisor's output. Round-trip verbatim; do not inspect or modify.

              - `Optional<String> stopReason`

                The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`).

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BetaCodeExecutionToolResultBlock`

          - `JsonValue type = "code_execution_tool_result"`

          - `BetaCodeExecutionToolResultBlockContent content`

            - `class BetaCodeExecutionToolResultError`

              - `JsonValue type = "code_execution_tool_result_error"`

              - `BetaCodeExecutionToolResultErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `UNAVAILABLE("unavailable")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

            - `class BetaCodeExecutionResultBlock`

              - `JsonValue type = "code_execution_result"`

              - `List<BetaCodeExecutionOutputBlock> content`

                - `JsonValue type = "code_execution_output"`

                - `String fileId`

              - `long returnCode`

              - `String stderr`

              - `String stdout`

            - `class BetaEncryptedCodeExecutionResultBlock`

              The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

              The API returns this block in place of `code_execution_result` when the code called the web search tool.

              See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=java) to learn more about programmatic tool calling.

              - `JsonValue type = "encrypted_code_execution_result"`

              - `List<BetaCodeExecutionOutputBlock> content`

                - `JsonValue type = "code_execution_output"`

                - `String fileId`

              - `String encryptedStdout`

              - `long returnCode`

              - `String stderr`

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BetaBashCodeExecutionToolResultBlock`

          - `JsonValue type = "bash_code_execution_tool_result"`

          - `Content content`

            - `class BetaBashCodeExecutionToolResultError`

              - `JsonValue type = "bash_code_execution_tool_result_error"`

              - `ErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `UNAVAILABLE("unavailable")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

            - `class BetaBashCodeExecutionResultBlock`

              - `JsonValue type = "bash_code_execution_result"`

              - `List<BetaBashCodeExecutionOutputBlock> content`

                - `JsonValue type = "bash_code_execution_output"`

                - `String fileId`

              - `long returnCode`

              - `String stderr`

              - `String stdout`

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BetaTextEditorCodeExecutionToolResultBlock`

          - `JsonValue type = "text_editor_code_execution_tool_result"`

          - `Content content`

            - `class BetaTextEditorCodeExecutionToolResultError`

              - `JsonValue type = "text_editor_code_execution_tool_result_error"`

              - `ErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `UNAVAILABLE("unavailable")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `FILE_NOT_FOUND("file_not_found")`

              - `Optional<String> errorMessage`

            - `class BetaTextEditorCodeExecutionViewResultBlock`

              - `JsonValue type = "text_editor_code_execution_view_result"`

              - `String content`

              - `FileType fileType`

                - `TEXT("text")`

                - `IMAGE("image")`

                - `PDF("pdf")`

              - `Optional<Long> numLines`

              - `Optional<Long> startLine`

              - `Optional<Long> totalLines`

            - `class BetaTextEditorCodeExecutionCreateResultBlock`

              - `JsonValue type = "text_editor_code_execution_create_result"`

              - `boolean isFileUpdate`

            - `class BetaTextEditorCodeExecutionStrReplaceResultBlock`

              - `JsonValue type = "text_editor_code_execution_str_replace_result"`

              - `Optional<List<String>> lines`

              - `Optional<Long> newLines`

              - `Optional<Long> newStart`

              - `Optional<Long> oldLines`

              - `Optional<Long> oldStart`

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BetaToolSearchToolResultBlock`

          - `JsonValue type = "tool_search_tool_result"`

          - `Content content`

            - `class BetaToolSearchToolResultError`

              - `JsonValue type = "tool_search_tool_result_error"`

              - `ErrorCode errorCode`

                - `INVALID_TOOL_INPUT("invalid_tool_input")`

                - `UNAVAILABLE("unavailable")`

                - `TOO_MANY_REQUESTS("too_many_requests")`

                - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `Optional<String> errorMessage`

            - `class BetaToolSearchToolSearchResultBlock`

              - `JsonValue type = "tool_search_tool_search_result"`

              - `List<BetaToolReferenceBlock> toolReferences`

                - `JsonValue type = "tool_reference"`

                - `String toolName`

                  minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

          - `String toolUseId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BetaMcpToolUseBlock`

          - `JsonValue type = "mcp_tool_use"`

          - `String id`

            pattern: ^[a-zA-Z0-9_-]+$

          - `Input input`

          - `String name`

            The name of the MCP tool

          - `String serverName`

            The name of the MCP server

        - `class BetaMcpToolResultBlock`

          - `JsonValue type = "mcp_tool_result"`

          - `Content content`

            - `String`

            - `List<BetaMcpToolResultContent>`

              - `class BetaTextBlock`

              - `class BetaMcpToolResultImageBlock`

                An image that an MCP tool returned. A `text` block takes the place of an image that is left out.

                - `JsonValue type = "image"`

                - `Source source`

                  The image's media type and base64 data.

                  - `class BetaBase64ImageSource`

                    - `JsonValue type = "base64"`

                    - `String data`

                      format: byte

                    - `MediaType mediaType`

                      - `IMAGE_JPEG("image/jpeg")`

                      - `IMAGE_PNG("image/png")`

                      - `IMAGE_GIF("image/gif")`

                      - `IMAGE_WEBP("image/webp")`

          - `boolean isError`

          - `String toolUseId`

            pattern: ^[a-zA-Z0-9_-]+$

        - `class BetaContainerUploadBlock`

          Response model for a file uploaded to the container.

          - `JsonValue type = "container_upload"`

          - `String fileId`

        - `class BetaCompactionBlock`

          A summary that stands in for the messages it summarizes.

          A block that carries a `signature` (the compact-2026-09-04 beta) never has
          null content. A block without a `signature` has null content when no
          summary was produced. A block with null content can be sent back as
          returned, and the server ignores it.

          - `JsonValue type = "compaction"`

          - `Optional<String> content`

            The summary text, or null when no summary was produced. Never null on a block that carries a `signature`.

          - `Optional<String> encryptedContent`

            Opaque metadata from prior compaction, to be round-tripped verbatim

          - `Optional<String> signature`

            Signature over the summary, to be sent back with the block verbatim

          - `Optional<List<ToolChange>> toolChanges`

            Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that take the request's `tools` to the tool set in effect when the summarized messages end. Absent, never `[]`, when those messages held no tool block or the server did not record the changes. The request's `tools` then apply after the summary, and a caller that still needs the changes sends them itself in a `role: "system"` message after the block. Send the block back unchanged. `null` and `[]` sent back mean absent.

            - `class BetaResponseToolAdditionBlock`

              An entry of a `compaction` block's `tool_changes`: a tool the
              compacted range made available, as a reference to a `tools` entry or
              MCP toolset, or as the tool definition in effect at the end of the
              range, by value. Send it back unchanged.

              - `JsonValue type = "tool_addition"`

              - `Tool tool`

                The tool made available: a reference to a `tools` entry or MCP toolset, or a `tool_definition` carrying the definition by value.

                - `class BetaResponseToolChangeToolReference`

                  Reference to a single tool, by the name the model uses to call it, as
                  a `compaction` block's `tool_changes` entry reports it: a tool
                  declared in `tools` or defined by an earlier `tool_addition` block.
                  Send it back unchanged with the block.

                  - `JsonValue type = "tool_reference"`

                  - `String name`

                - `class BetaResponseToolChangeMcpToolReference`

                  Reference to a single MCP tool, by its server and its name on that
                  server, as a `compaction` block's `tool_changes` entry reports it.
                  Send it back unchanged with the block.

                  - `JsonValue type = "mcp_tool_reference"`

                  - `String name`

                  - `String serverName`

                - `class BetaResponseToolChangeMcpToolsetReference`

                  Reference to every tool in the named MCP server's toolset, as a
                  `compaction` block's `tool_changes` entry reports it. Send it back
                  unchanged with the block.

                  - `JsonValue type = "mcp_toolset_reference"`

                  - `String serverName`

                - `class BetaToolChangeToolDefinition`

                  A tool defined by value, as a `compaction` block's `tool_changes` entry
                  reports it: `definition` is the tool's definition as it was sent, in the
                  form of a `tools` entry, without `cache_control`. Send it back unchanged
                  with the block.

                  - `JsonValue type = "tool_definition"`

                  - `BetaResponseToolUnion definition`

                    - `class BetaResponseTool`

                      A custom tool definition, as sent.

                      - `Optional<Type> type`

                      - `BetaResponseToolInputSchema inputSchema`

                        [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                        This defines the shape of the `input` that your tool accepts and that the model will produce.

                        - `JsonValue type = "object"`

                        - `Optional<Properties> properties`

                        - `Optional<List<String>> required`

                      - `String name`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                        minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<String> description`

                        Description of what this tool does.

                        Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                      - `Optional<Boolean> eagerInputStreaming`

                        Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolBash20241022`

                      - `JsonValue type = "bash_20241022"`

                      - `JsonValue name = "bash"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                        - `JsonValue type = "ephemeral"`

                        - `Optional<Ttl> ttl`

                          The time-to-live for the cache control breakpoint.

                          This may be one the following values:

                          - `5m`: 5 minutes
                          - `1h`: 1 hour

                          Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                          - `TTL_5M("5m")`

                          - `TTL_1H("1h")`

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolBash20250124`

                      - `JsonValue type = "bash_20250124"`

                      - `JsonValue name = "bash"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20250522`

                      - `JsonValue type = "code_execution_20250522"`

                      - `JsonValue name = "code_execution"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20250825`

                      - `JsonValue type = "code_execution_20250825"`

                      - `JsonValue name = "code_execution"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20260120`

                      A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                      REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                      See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

                      - `JsonValue type = "code_execution_20260120"`

                      - `JsonValue name = "code_execution"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20260521`

                      Code execution tool with REPL state persistence.

                      - `JsonValue type = "code_execution_20260521"`

                      - `JsonValue name = "code_execution"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaBrowserToolset20260801`

                      The browser toolset: a single `tools[]` entry (carrying no
                      `name`) that declares the browser tool family. The model is served
                      the family's tool with any members disabled via `configs` removed
                      from its schema.

                      - `JsonValue type = "browser_toolset_20260801"`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaBrowserToolsetConfigs> configs`

                        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                        - `Optional<BetaBrowserTypeConfig> type`

                          `type`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserCloseTabConfig> closeTab`

                          `close_tab`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserDoubleClickConfig> doubleClick`

                          `double_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserFileUploadConfig> fileUpload`

                          `file_upload`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserFindConfig> find`

                          `find`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserFormInputConfig> formInput`

                          `form_input`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserGetPageTextConfig> getPageText`

                          `get_page_text`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserHoldKeyConfig> holdKey`

                          `hold_key`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserHoverConfig> hover`

                          `hover`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserJavascriptExecConfig> javascriptExec`

                          `javascript_exec`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserKeyConfig> key`

                          `key`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserLeftClickConfig> leftClick`

                          `left_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserLeftClickDragConfig> leftClickDrag`

                          `left_click_drag`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserLeftMouseDownConfig> leftMouseDown`

                          `left_mouse_down`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserLeftMouseUpConfig> leftMouseUp`

                          `left_mouse_up`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserListTabsConfig> listTabs`

                          `list_tabs`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserMiddleClickConfig> middleClick`

                          `middle_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserMouseMoveConfig> mouseMove`

                          `mouse_move`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserNavigateConfig> navigate`

                          `navigate`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserNewTabConfig> newTab`

                          `new_tab`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserReadConsoleConfig> readConsole`

                          `read_console`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserReadNetworkConfig> readNetwork`

                          `read_network`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserReadPageConfig> readPage`

                          `read_page`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserRightClickConfig> rightClick`

                          `right_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserScreenshotConfig> screenshot`

                          `screenshot`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserScrollConfig> scroll`

                          `scroll`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserScrollToConfig> scrollTo`

                          `scroll_to`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserSwitchTabConfig> switchTab`

                          `switch_tab`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserTripleClickConfig> tripleClick`

                          `triple_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserWaitConfig> wait`

                          `wait`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaBrowserZoomConfig> zoom`

                          `zoom`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `class BetaToolComputerUse20241022`

                      - `JsonValue type = "computer_20241022"`

                      - `long displayHeightPx`

                        The height of the display in pixels.

                        minimum: 1

                      - `long displayWidthPx`

                        The width of the display in pixels.

                        minimum: 1

                      - `JsonValue name = "computer"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> displayNumber`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaMemoryTool20250818`

                      - `JsonValue type = "memory_20250818"`

                      - `JsonValue name = "memory"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolComputerUse20250124`

                      - `JsonValue type = "computer_20250124"`

                      - `long displayHeightPx`

                        The height of the display in pixels.

                        minimum: 1

                      - `long displayWidthPx`

                        The width of the display in pixels.

                        minimum: 1

                      - `JsonValue name = "computer"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> displayNumber`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20241022`

                      - `JsonValue type = "text_editor_20241022"`

                      - `JsonValue name = "str_replace_editor"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolComputerUse20251124`

                      - `JsonValue type = "computer_20251124"`

                      - `long displayHeightPx`

                        The height of the display in pixels.

                        minimum: 1

                      - `long displayWidthPx`

                        The width of the display in pixels.

                        minimum: 1

                      - `JsonValue name = "computer"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> displayNumber`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `Optional<Boolean> enableZoom`

                        Whether to enable an action to take a zoomed-in screenshot of the screen.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaComputerToolset20260801`

                      The computer toolset: a single `tools[]` entry (carrying no
                      `name`) that declares the computer tool family. The model is
                      served the family's tool with any members disabled via `configs`
                      removed from its schema. Every member is enabled by default, zoom
                      included. The single-tool options `display_number` and
                      `enable_zoom` are not fields of a toolset entry — it carries only
                      `type`, `configs`, and `cache_control`; zoom is controlled
                      via `configs.zoom.enabled`.

                      - `JsonValue type = "computer_toolset_20260801"`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaComputerToolsetConfigs> configs`

                        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                        - `Optional<BetaComputerTypeConfig> type`

                          `type`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerCursorPositionConfig> cursorPosition`

                          `cursor_position`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerDoubleClickConfig> doubleClick`

                          `double_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerHoldKeyConfig> holdKey`

                          `hold_key`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerKeyConfig> key`

                          `key`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerLeftClickConfig> leftClick`

                          `left_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerLeftClickDragConfig> leftClickDrag`

                          `left_click_drag`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerLeftMouseDownConfig> leftMouseDown`

                          `left_mouse_down`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerLeftMouseUpConfig> leftMouseUp`

                          `left_mouse_up`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerMiddleClickConfig> middleClick`

                          `middle_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerMouseMoveConfig> mouseMove`

                          `mouse_move`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerRightClickConfig> rightClick`

                          `right_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerScreenshotConfig> screenshot`

                          `screenshot`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerScrollConfig> scroll`

                          `scroll`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerTripleClickConfig> tripleClick`

                          `triple_click`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerWaitConfig> wait`

                          `wait`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `Optional<BetaComputerZoomConfig> zoom`

                          `zoom`'s config overrides.

                          - `Optional<Boolean> deferLoading`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `Optional<Boolean> enabled`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `class BetaToolTextEditor20250124`

                      - `JsonValue type = "text_editor_20250124"`

                      - `JsonValue name = "str_replace_editor"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20250429`

                      - `JsonValue type = "text_editor_20250429"`

                      - `JsonValue name = "str_replace_based_edit_tool"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20250728`

                      - `JsonValue type = "text_editor_20250728"`

                      - `JsonValue name = "str_replace_based_edit_tool"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<List<InputExample>> inputExamples`

                      - `Optional<Long> maxCharacters`

                        Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaWebSearchTool20250305`

                      - `JsonValue type = "web_search_20250305"`

                      - `JsonValue name = "web_search"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `Optional<List<String>> blockedDomains`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaUserLocation> userLocation`

                        Parameters for the user's location. Used to provide more relevant search results.

                        - `JsonValue type = "approximate"`

                        - `Optional<String> city`

                          The city of the user.

                          minLength: 1, maxLength: 255

                        - `Optional<String> country`

                          The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                          minLength: 2, maxLength: 2

                        - `Optional<String> region`

                          The region of the user.

                          minLength: 1, maxLength: 255

                        - `Optional<String> timezone`

                          The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                          minLength: 1, maxLength: 255

                    - `class BetaWebFetchTool20250910`

                      - `JsonValue type = "web_fetch_20250910"`

                      - `JsonValue name = "web_fetch"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        List of domains to allow fetching from

                      - `Optional<List<String>> blockedDomains`

                        List of domains to block fetching from

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaCitationsConfigParam> citations`

                        Citations configuration for fetched documents. Citations are disabled by default.

                        - `Optional<Boolean> enabled`

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxContentTokens`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaWebFetchUrlSources> urlSources`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `Optional<ClientToolResults> clientToolResults`

                          Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                          - `class BetaWebFetchUrlSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                            - `JsonValue type = "all"`

                          - `class BetaWebFetchUrlSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                            - `JsonValue type = "none"`

                          - `class BetaWebFetchUrlSourceOnly`

                            The tool filter variant under which only the named tools' results
                            contribute.

                            - `JsonValue type = "only"`

                            - `List<BetaWebFetchUrlSourceToolReference> tools`

                              - `JsonValue type = "tool_reference"`

                              - `String name`

                          - `class BetaWebFetchUrlSourceExcept`

                            The tool filter variant under which every result but the named
                            tools' contributes.

                            - `JsonValue type = "except"`

                            - `List<BetaWebFetchUrlSourceToolReference> tools`

                              - `JsonValue type = "tool_reference"`

                              - `String name`

                        - `Optional<ServerToolResults> serverToolResults`

                          Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                          - `class BetaWebFetchUrlSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                          - `class BetaWebFetchUrlSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                          - `class BetaWebFetchUrlSourceOnly`

                            The tool filter variant under which only the named tools' results
                            contribute.

                          - `class BetaWebFetchUrlSourceExcept`

                            The tool filter variant under which every result but the named
                            tools' contributes.

                        - `Optional<UserInput> userInput`

                          Whether URLs in user messages are fetchable: "all" or "none".

                          - `class BetaWebFetchUrlSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                          - `class BetaWebFetchUrlSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                    - `class BetaWebSearchTool20260209`

                      - `JsonValue type = "web_search_20260209"`

                      - `JsonValue name = "web_search"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `Optional<List<String>> blockedDomains`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaUserLocation> userLocation`

                        Parameters for the user's location. Used to provide more relevant search results.

                    - `class BetaWebFetchTool20260209`

                      - `JsonValue type = "web_fetch_20260209"`

                      - `JsonValue name = "web_fetch"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        List of domains to allow fetching from

                      - `Optional<List<String>> blockedDomains`

                        List of domains to block fetching from

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaCitationsConfigParam> citations`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxContentTokens`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaWebFetchUrlSources> urlSources`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                    - `class BetaWebFetchTool20260309`

                      Web fetch tool with use_cache parameter for bypassing cached content.

                      - `JsonValue type = "web_fetch_20260309"`

                      - `JsonValue name = "web_fetch"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        List of domains to allow fetching from

                      - `Optional<List<String>> blockedDomains`

                        List of domains to block fetching from

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaCitationsConfigParam> citations`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxContentTokens`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaWebFetchUrlSources> urlSources`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `Optional<Boolean> useCache`

                        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                    - `class BetaWebSearchTool20260318`

                      - `JsonValue type = "web_search_20260318"`

                      - `JsonValue name = "web_search"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `Optional<List<String>> blockedDomains`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<ResponseInclusion> responseInclusion`

                        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                        - `FULL("full")`

                        - `EXCLUDED("excluded")`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaUserLocation> userLocation`

                        Parameters for the user's location. Used to provide more relevant search results.

                    - `class BetaWebFetchTool20260318`

                      - `JsonValue type = "web_fetch_20260318"`

                      - `JsonValue name = "web_fetch"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<List<String>> allowedDomains`

                        List of domains to allow fetching from

                      - `Optional<List<String>> blockedDomains`

                        List of domains to block fetching from

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaCitationsConfigParam> citations`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxContentTokens`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<ResponseInclusion> responseInclusion`

                        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                        - `FULL("full")`

                        - `EXCLUDED("excluded")`

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                      - `Optional<BetaWebFetchUrlSources> urlSources`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `Optional<Boolean> useCache`

                        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                    - `class BetaAdvisorTool20260301`

                      - `JsonValue type = "advisor_20260301"`

                      - `Model model`

                        The model that will complete your prompt.

                        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                        - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

                          Powerful intelligence for coding, knowledge work, and long-running agents

                        - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

                          Efficient model for coding and agents

                        - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

                          Built for the most ambitious work in coding, enterprise workflows, and the sciences

                        - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

                          Built for the most demanding cybersecurity and life sciences research, available through verification programs

                        - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

                          Fastest model for high-volume, real-time tasks

                        - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

                          Efficient model for coding and agents

                        - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

                          Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                        - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

                          Powerful intelligence for coding, knowledge work, and long-running agents

                        - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

                          Our most capable model for cybersecurity and biology research, available through trusted access programs

                        - `CLAUDE_SONNET_5("claude-sonnet-5")`

                          Efficient model for coding and agents

                        - `CLAUDE_FABLE_5("claude-fable-5")`

                          Next generation of intelligence for the hardest knowledge work and coding problems

                        - `CLAUDE_MYTHOS_5("claude-mythos-5")`

                          Most capable model for cybersecurity and biology research

                        - `CLAUDE_OPUS_5("claude-opus-5")`

                          Powerful intelligence for long-running agents and coding

                        - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

                          Powerful intelligence for long-running agents and coding

                        - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

                          Powerful intelligence for long-running agents and coding

                        - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

                          Powerful intelligence for long-running agents and coding

                        - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

                          Best combination of speed and intelligence

                        - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

                        - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

                        - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

                          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                          Powerful intelligence for long-running agents and coding

                        - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

                          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                          Powerful intelligence for long-running agents and coding

                      - `JsonValue name = "advisor"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<BetaCacheControlEphemeral> caching`

                        Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Long> maxTokens`

                        Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                        minimum: 1024

                      - `Optional<Long> maxUses`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolSearchToolBm25_20251119`

                      - `Type type`

                        - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

                        - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                      - `JsonValue name = "tool_search_tool_bm25"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolSearchToolRegex20251119`

                      - `Type type`

                        - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

                        - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                      - `JsonValue name = "tool_search_tool_regex"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<List<AllowedCaller>> allowedCallers`

                        - `DIRECT("direct")`

                        - `CODE_EXECUTION_20250825("code_execution_20250825")`

                        - `CODE_EXECUTION_20260120("code_execution_20260120")`

                        - `CODE_EXECUTION_20260521("code_execution_20260521")`

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Boolean> deferLoading`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `Optional<Boolean> strict`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaMcpToolset`

                      Configuration for a group of tools from an MCP server.

                      Allows configuring enabled status and defer_loading for all tools
                      from an MCP server, with optional per-tool overrides.

                      - `JsonValue type = "mcp_toolset"`

                      - `String mcpServerName`

                        Name of the MCP server to configure tools for

                        minLength: 1, maxLength: 255

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Configs> configs`

                        Configuration overrides for specific tools, keyed by tool name

                        - `Optional<Boolean> deferLoading`

                        - `Optional<Boolean> enabled`

                      - `Optional<BetaMcpToolDefaultConfig> defaultConfig`

                        Default configuration applied to all tools from this server

                        - `Optional<Boolean> deferLoading`

                        - `Optional<Boolean> enabled`

                      - `Optional<List<BetaMcpToolParam>> tools`

                        The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                        - `InputSchema inputSchema`

                          The tool's input schema as the MCP server lists it, verbatim.

                        - `String name`

                          The tool's name as the MCP server lists it (not prefixed with the server name).

                          minLength: 1

                        - `Optional<String> description`

                          The tool's description as the MCP server lists it.

                    - `class BetaWaitTool20261101`

                      The tool that the model calls when it has nothing to do until a running
                      tool call has a result.

                      Declare it from the first request of a conversation, so that `tools` does not
                      change midway. A request must declare it once `messages` holds a `tool_result`
                      whose `status` is `running`, or a later result for the same call.

                      The API does not wait. After a `wait` call, send your next request when a
                      result is ready, or when any `timeout_seconds` in the `wait` call's input or
                      your `max_wait_seconds` has passed. In that request, answer the `wait` call
                      with a `tool_result` of its own, and send each ready result as a `tool_result`
                      with the `tool_use_id` of the call that it belongs to.

                      - `JsonValue type = "wait_20261101"`

                      - `JsonValue name = "wait"`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `Optional<BetaCacheControlEphemeral> cacheControl`

                        Create a cache control breakpoint at this content block.

                      - `Optional<Long> maxWaitSeconds`

                        The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                        minimum: 1, maximum: 86400

            - `class BetaResponseToolRemovalBlock`

              An entry of a `compaction` block's `tool_changes`: a tool of the
              request's `tools` (or an MCP tool or toolset) that the compacted range
              withdrew. Send it back unchanged.

              - `JsonValue type = "tool_removal"`

              - `Tool tool`

                A reference to the withdrawn `tools` entry, MCP tool or MCP toolset.

                - `class BetaResponseToolChangeToolReference`

                  Reference to a single tool, by the name the model uses to call it, as
                  a `compaction` block's `tool_changes` entry reports it: a tool
                  declared in `tools` or defined by an earlier `tool_addition` block.
                  Send it back unchanged with the block.

                - `class BetaResponseToolChangeMcpToolReference`

                  Reference to a single MCP tool, by its server and its name on that
                  server, as a `compaction` block's `tool_changes` entry reports it.
                  Send it back unchanged with the block.

                - `class BetaResponseToolChangeMcpToolsetReference`

                  Reference to every tool in the named MCP server's toolset, as a
                  `compaction` block's `tool_changes` entry reports it. Send it back
                  unchanged with the block.

        - `class BetaFallbackBlock`

          Marks the point in `content` where one model's output gives way to the next.

          One block appears per hop where a preceding model actually ran this turn and
          declined. A turn where no preceding model ran and declined has no such
          boundary and carries no block — the signal for whether a fallback model
          served the response is the presence of a `fallback_message` entry in
          `usage.iterations`, not this block.

          The block is treated like a server-tool content block for streaming: it
          arrives via the standard `content_block_start` / `content_block_stop`
          pair and carries no deltas.

          - `JsonValue type = "fallback"`

          - `BetaFallbackInfo from`

            The model whose output ends at this point — the model that declined at this hop. When the declining hop is the requested model, its `model` echoes the top-level `model` string the caller sent (alias or canonical); when the declining hop is a fallback model, its `model` is that model's canonical id.

            - `Model model`

              The model that will complete your prompt.

              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `BetaFallbackInfo to`

            The fallback model producing the content that follows this block. Its `model` is always the canonical id.

          - `BetaFallbackRefusalTrigger trigger`

            What caused the `from` model to hand over at this hop.

            - `JsonValue type = "refusal"`

            - `Optional<Category> category`

              The policy category that triggered the `from` model's refusal at this hop. `null` when the refusal doesn't map to a named category. Same vocabulary as `stop_details.category`.

              - `CYBER("cyber")`

                The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

              - `BIO("bio")`

                The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

              - `FRONTIER_LLM("frontier_llm")`

                The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

              - `REASONING_EXTRACTION("reasoning_extraction")`

                The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

              - `GENERAL_HARMS("general_harms")`

                The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

              - `CRYPTANALYSIS("cryptanalysis")`

                The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

        - `class BetaMcpToolListingBlock`

          The tool listing the server fetched from an MCP server while producing
          this response. Send the assistant message back unchanged, this block
          included, so later requests use this listing instead of asking the MCP
          server again.

          - `JsonValue type = "mcp_tool_listing"`

          - `String mcpServerName`

          - `List<BetaMcpTool> tools`

            - `InputSchema inputSchema`

            - `String name`

            - `Optional<String> description`

      - `Optional<BetaContextManagementResponse> contextManagement`

        Context management response.

        Information about context management strategies applied during the request.

        - `List<AppliedEdit> appliedEdits`

          List of context management edits that were applied.

          - `class BetaClearToolUses20250919EditResponse`

            - `JsonValue type = "clear_tool_uses_20250919"`

              The type of context management edit applied.

            - `long clearedInputTokens`

              Number of input tokens cleared by this edit.

              minimum: 0

            - `long clearedToolUses`

              Number of tool uses that were cleared.

              minimum: 0

          - `class BetaClearThinking20251015EditResponse`

            - `JsonValue type = "clear_thinking_20251015"`

              The type of context management edit applied.

            - `long clearedInputTokens`

              Number of input tokens cleared by this edit.

              minimum: 0

            - `long clearedThinkingTurns`

              Number of thinking turns that were cleared.

              minimum: 0

      - `Optional<BetaDiagnostics> diagnostics`

        Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

        - `Optional<BetaCacheMissReason> cacheMissReason`

          Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

          - `class BetaCacheMissModelChanged`

            A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "model_changed"`

            - `long cacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class BetaCacheMissSystemChanged`

            A `cache_miss_reason` for a request whose `system` differs from the previous request's.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "system_changed"`

            - `long cacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class BetaCacheMissToolsChanged`

            A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "tools_changed"`

            - `long cacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class BetaCacheMissMessagesChanged`

            A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "messages_changed"`

            - `long cacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class BetaCacheMissPreviousMessageNotFound`

            A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

            This doesn't mean that this request changed.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "previous_message_not_found"`

          - `class BetaCacheMissUnavailable`

            A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

            This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonValue type = "unavailable"`

      - `Model model`

        The model that will complete your prompt.

        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `JsonValue role = "assistant"`

        Conversational role of the generated message.

        This will always be `"assistant"`.

      - `Optional<BetaStopDetails> stopDetails`

        Structured information about why model output stopped.

        This is `null` when the `stop_reason` has no additional detail to report.

        - `class BetaRefusalStopDetails`

          Structured information about a refusal.

          - `JsonValue type = "refusal"`

          - `Optional<Category> category`

            The policy category that triggered the refusal.

            `null` when the refusal doesn't map to a named category.

            - `CYBER("cyber")`

              The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

            - `BIO("bio")`

              The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

            - `FRONTIER_LLM("frontier_llm")`

              The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

            - `REASONING_EXTRACTION("reasoning_extraction")`

              The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

            - `GENERAL_HARMS("general_harms")`

              The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

            - `CRYPTANALYSIS("cryptanalysis")`

              The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

          - `Optional<String> explanation`

            Human-readable explanation of the refusal.

            This text is not guaranteed to be stable. `null` when no explanation is available for the category.

          - `Optional<String> fallbackCreditToken`

            Opaque code that refunds the cache-miss cost when retrying this refused
            request on the fallback model. Pass it as `fallback_credit_token` on the
            retry request. Expires 5 minutes after the refusal.

            The retry is sent either with the same request body (`system`, `messages`,
            `tools`, and other render-shaping fields), or with the same body plus one
            appended `assistant` message whose content is the partial text (with any
            trailing whitespace stripped from the final text block) and paired
            server-tool blocks from this refusal — which also authorizes that
            appended turn as an assistant-prefill continuation on models that otherwise
            disallow prefill. A token minted mid-server-tool-loop whose partial content
            was continuable may only be redeemed the second way — if a same-body retry
            is rejected with a 400 saying the token must be redeemed by continuing the
            partial response, retry the second way instead. Either way: same workspace,
            same platform; a mismatch is a 400. Resending a token for an already-warm
            prefix is permitted but yields no additional credit.

            `null` when the refused model isn't eligible for a fallback credit.

          - `Optional<Boolean> fallbackHasPrefillClaim`

            Whether the accompanying `fallback_credit_token` may be redeemed with the
            appended-assistant retry form. Only set when `fallback_credit_token` is
            present.

            `true`: retry by resending the same request body plus one appended
            `assistant` message whose content is this response's `content` with any
            trailing whitespace stripped from the final text block and unpaired
            `tool_use` blocks omitted (the same appended-turn shape described on
            `fallback_credit_token`), with the token attached. `false`: retry by
            resending the original request body unchanged, with the token attached —
            the appended-assistant form is not available for this refusal (no
            continuable partial content, or the request uses `output_format` or a
            `tool_choice` that forces tool use). One exception: when the request used
            `output_format` or a forced `tool_choice` and the refusal arrived after
            server tools (including MCP connector tools) had already executed, the
            token may not be redeemable by either retry form; if the exact-body retry
            is then rejected with a 400 saying the token must be redeemed by
            continuing the partial response, discard the token and retry without it.

            Advisory: if an appended-assistant retry is rejected with a 400 despite
            `true`, fall back to resending the original request body with the token.

          - `Optional<String> recommendedModel`

            The server's suggested retry target for this refusal. Populated when a fallback attempt could not be made (the fallback model's rate limit was exhausted, or it was overloaded); names the fallback model the caller can retry directly. Null otherwise.

          - `Optional<BetaRefusalStopDetailsResumption> resumption`

            Whether another model can take over the turn with a token. `null` when the request does not enable `resumption`. When it is set, `fallback_credit_token` and `fallback_has_prefill_claim` are `null`.

            - `class BetaResumptionAvailableOnOtherModel`

              This refusal has a token for another model.

              - `JsonValue type = "available_on_other_model"`

              - `String token`

                Opaque token that lets another model take over the turn. Send the request again with `model` set to a permitted fallback target of the model that refused, without `fallbacks`, and with `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token. To continue the turn, end `messages` in all of the complete blocks of the turn. To start again, send none of them. The token expires 5 minutes after the refusal.

            - `class BetaResumptionUnavailable`

              This stop has no token.

              - `JsonValue type = "unavailable"`

        - `class BetaPauseStopDetails`

          The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.

          - `JsonValue type = "pause_turn"`

          - `BetaStopDetailsResumption resumption`

            Whether this stop has a token.

            - `class BetaResumptionAvailable`

              This stop has a token.

              - `JsonValue type = "available"`

              - `String token`

                Opaque token that continues the turn. Send the request again with the response's content at the end of `messages` in an `assistant` message, and `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token.

                Store the token and send it back unchanged, within 24 hours. It can be far larger than the rest of the response, and its size and encoding can change.

            - `class BetaResumptionUnavailable`

              This stop has no token.

        - `class BetaMaxTokensStopDetails`

          The response reached `max_tokens`.

          - `JsonValue type = "max_tokens"`

          - `BetaStopDetailsResumption resumption`

            Whether this stop has a token.

        - `class BetaServerTimeoutStopDetails`

          The response reached the server timeout.

          - `JsonValue type = "server_timeout"`

          - `BetaStopDetailsResumption resumption`

            Whether this stop has a token.

        - `class BetaEndTurnStopDetails`

          The model reached a natural stopping point.

          - `JsonValue type = "end_turn"`

        - `class BetaToolUseStopDetails`

          The model called one or more tools.

          - `JsonValue type = "tool_use"`

        - `class BetaStopSequenceStopDetails`

          The model wrote a stop sequence.

          - `JsonValue type = "stop_sequence"`

        - `class BetaCompactionStopDetails`

          The server compacted the conversation.

          - `JsonValue type = "compaction"`

        - `class BetaModelContextWindowExceededStopDetails`

          The turn filled the model's context window.

          - `JsonValue type = "model_context_window_exceeded"`

        - `class BetaSchemaEnforcementFailedStopDetails`

          The model's output didn't match your schema.

          - `JsonValue type = "schema_enforcement_failed"`

      - `Optional<BetaStopReason> stopReason`

        The reason the response stopped.

        Possible values:

        * `"end_turn"`: The model reached a natural stopping point.
        * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
        * `"stop_sequence"`: The model generated one of your `stop_sequences`.
        * `"tool_use"`: The model called one or more tools.
        * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
        * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
        * `"model_context_window_exceeded"`: The model reached its context window limit.
        * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

        This value is null only in the `message_start` event of a streaming response.

        - `END_TURN("end_turn")`

        - `MAX_TOKENS("max_tokens")`

        - `STOP_SEQUENCE("stop_sequence")`

        - `TOOL_USE("tool_use")`

        - `PAUSE_TURN("pause_turn")`

        - `SERVER_TIMEOUT("server_timeout")`

        - `COMPACTION("compaction")`

        - `REFUSAL("refusal")`

        - `MODEL_CONTEXT_WINDOW_EXCEEDED("model_context_window_exceeded")`

        - `SCHEMA_ENFORCEMENT_FAILED("schema_enforcement_failed")`

      - `Optional<String> stopSequence`

        Which custom stop sequence was generated, if any.

        This value will be a non-null string if one of your custom stop sequences was generated.

      - `BetaUsage usage`

        Billing and rate-limit usage.

        Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

        Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

        For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

        Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

        - `Optional<BetaCacheCreation> cacheCreation`

          Breakdown of cached tokens by TTL

          - `long ephemeral1hInputTokens`

            The number of input tokens used to create the 1 hour cache entry.

            minimum: 0

          - `long ephemeral5mInputTokens`

            The number of input tokens used to create the 5 minute cache entry.

            minimum: 0

        - `Optional<Long> cacheCreationInputTokens`

          The number of input tokens used to create the cache entry.

          minimum: 0

        - `Optional<Long> cacheReadInputTokens`

          The number of input tokens read from the cache.

          minimum: 0

        - `Optional<BetaFallbackCreditUsage> fallbackCredit`

          Outcome of the `fallback_credit_token` presented on this request.

          Present on every response to a non-batch request that carried a
          `fallback_credit_token`, in either redemption mode; absent otherwise (batch
          items accept and ignore the token and carry no outcome object).

          - `Status status`

            Whether the fallback-credit reprice was applied to this response's billing.

            A union discriminated on `type`. `redeemed`: the retry is billed as if
            the conversation had been on the retry model all along — including when the
            resulting shift is zero because there was nothing to move. `not_applied`:
            no reprice was applied; the arm's `reason` says why.

            - `class BetaFallbackCreditRedeemed`

              The reprice was applied: the retry is billed as if the conversation
              had been on the retry model all along.

              - `JsonValue type = "redeemed"`

            - `class BetaFallbackCreditNotApplied`

              No reprice was applied; `reason` says why.

              - `JsonValue type = "not_applied"`

              - `Reason reason`

                Why the reprice was not applied.

                A closed enum; additions to the redemption-check vocabulary arrive as
                deliberate schema updates.

                - `BODY_MISMATCH("body_mismatch")`

                - `CONTINUATION_EXCLUDED("continuation_excluded")`

                - `CONTINUATION_ONLY("continuation_only")`

                - `EXPIRED("expired")`

                - `INVALID_TARGET_MODEL("invalid_target_model")`

                - `NOT_ENABLED("not_enabled")`

                - `REPRICE_UNAVAILABLE("reprice_unavailable")`

                - `TEMPORARILY_UNAVAILABLE("temporarily_unavailable")`

                - `VARIANT_FIELDS_PRESENT("variant_fields_present")`

                - `WRONG_ORGANIZATION("wrong_organization")`

                - `WRONG_PLATFORM("wrong_platform")`

                - `WRONG_WORKSPACE("wrong_workspace")`

              - `Optional<List<String>> removeToRedeem`

                Request fields to remove before retrying, so the retry can redeem this
                token.

                Present exactly when `reason` is `variant_fields_present` — never null,
                never an empty array; absent otherwise. Fields are named only from your own request, and only after
                the sealed variant hash matched. A served best-effort retry has already
                been billed at normal price; nothing redeems retroactively, but a corrected
                re-send inside the token's five-minute window can still redeem.

        - `Optional<String> inferenceGeo`

          The geographic region where inference was performed for this request.

        - `long inputTokens`

          The number of input tokens which were used.

          minimum: 0

        - `Optional<List<Iteration>> iterations`

          Per-iteration token usage breakdown.

          Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

          - Calculate the context window size from the last `message` entry
          - Understand token accumulation across server-side tool use loops

          A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

          - `class BetaMessageIterationUsage`

            Token usage for a sampling iteration.

            - `JsonValue type = "message"`

              Usage for a sampling iteration

            - `Optional<BetaCacheCreation> cacheCreation`

              Breakdown of cached tokens by TTL

            - `long cacheCreationInputTokens`

              The number of input tokens used to create the cache entry.

              minimum: 0

            - `long cacheReadInputTokens`

              The number of input tokens read from the cache.

              minimum: 0

            - `long inputTokens`

              The number of input tokens which were used.

              minimum: 0

            - `Optional<Model> model`

              The model that will complete your prompt.

              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `long outputTokens`

              The number of output tokens which were used.

              minimum: 0

          - `class BetaCompactionIterationUsage`

            Token usage for a compaction iteration.

            - `JsonValue type = "compaction"`

              Usage for a compaction iteration

            - `Optional<BetaCacheCreation> cacheCreation`

              Breakdown of cached tokens by TTL

            - `long cacheCreationInputTokens`

              The number of input tokens used to create the cache entry.

              minimum: 0

            - `long cacheReadInputTokens`

              The number of input tokens read from the cache.

              minimum: 0

            - `long inputTokens`

              The number of input tokens which were used.

              minimum: 0

            - `long outputTokens`

              The number of output tokens which were used.

              minimum: 0

          - `class BetaAdvisorMessageIterationUsage`

            Token usage for an advisor sub-inference iteration.

            - `JsonValue type = "advisor_message"`

              Usage for an advisor sub-inference iteration

            - `Optional<BetaCacheCreation> cacheCreation`

              Breakdown of cached tokens by TTL

            - `long cacheCreationInputTokens`

              The number of input tokens used to create the cache entry.

              minimum: 0

            - `long cacheReadInputTokens`

              The number of input tokens read from the cache.

              minimum: 0

            - `long inputTokens`

              The number of input tokens which were used.

              minimum: 0

            - `Model model`

              The model that will complete your prompt.

              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `long outputTokens`

              The number of output tokens which were used.

              minimum: 0

          - `class BetaFallbackMessageIterationUsage`

            Token usage for the fallback-model attempt of a server-side fallback request.

            The terminal entry of a fallback-served turn: when a fallback hop's
            output is the returned message, the entry for the iteration that
            completed it carries this type in place of `message`. A declined hop
            and the serving hop's earlier tool-loop iterations produce `message`
            entries. Whether a fallback model served the response is signalled by
            the presence of this entry in `usage.iterations`.

            - `JsonValue type = "fallback_message"`

              Usage for the fallback-model attempt that served the response

            - `Optional<BetaCacheCreation> cacheCreation`

              Breakdown of cached tokens by TTL

            - `long cacheCreationInputTokens`

              The number of input tokens used to create the cache entry.

              minimum: 0

            - `long cacheReadInputTokens`

              The number of input tokens read from the cache.

              minimum: 0

            - `long inputTokens`

              The number of input tokens which were used.

              minimum: 0

            - `Model model`

              The model that will complete your prompt.

              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `long outputTokens`

              The number of output tokens which were used.

              minimum: 0

        - `long outputTokens`

          The number of output tokens which were used.

          minimum: 0

        - `Optional<BetaOutputTokensDetails> outputTokensDetails`

          Breakdown of output tokens by category.

          `output_tokens` remains the inclusive, authoritative total used for billing.
          This object provides a read-only decomposition for observability — for example,
          how many of the billed output tokens were spent on internal reasoning that may
          have been summarized before being returned to you.

          - `long thinkingTokens`

            Number of output tokens the model generated as internal reasoning, including
            the thinking-block delimiter tokens.

            Reflects the raw reasoning the model produced, not the (possibly shorter)
            summarized thinking text returned in the response body. It may differ from the model's exact
            generation count by a small number of tokens. Always ≤ `output_tokens`;
            `output_tokens - thinking_tokens` approximates the non-reasoning output.

            minimum: 0

        - `Optional<BetaServerToolUsage> serverToolUse`

          The number of server tool requests.

          - `long webFetchRequests`

            The number of web fetch tool requests.

            minimum: 0

          - `long webSearchRequests`

            The number of web search tool requests.

            minimum: 0

        - `Optional<ServiceTier> serviceTier`

          If the request used the priority, standard, or batch tier.

          - `STANDARD("standard")`

          - `PRIORITY("priority")`

          - `BATCH("batch")`

        - `Optional<Speed> speed`

          The inference speed mode used for this request.

          - `STANDARD("standard")`

          - `FAST("fast")`

      - `Optional<List<BetaIncompleteContentBlock>> incompleteContent`

        The block that was left out of `content` because the response stopped before the block finished. `[]` when no block was left out or the block is not shown, and in `message_start`: a streaming client builds the list from the block that closes with `incomplete: true`. Do not send an item back in a request.

        - `class BetaIncompleteTextBlock`

          - `JsonValue type = "incomplete_text"`

          - `Optional<List<BetaTextCitation>> citations`

            - `class BetaCitationCharLocation`

            - `class BetaCitationPageLocation`

            - `class BetaCitationContentBlockLocation`

            - `class BetaCitationsWebSearchResultLocation`

            - `class BetaCitationSearchResultLocation`

          - `String text`

        - `class BetaIncompleteThinkingBlock`

          - `JsonValue type = "incomplete_thinking"`

          - `String thinking`

        - `class BetaIncompleteToolUseBlock`

          - `JsonValue type = "incomplete_tool_use"`

          - `String name`

          - `String partialJson`

            The input so far. It can be empty, and it can be invalid JSON.

          - `String toolUseId`

          - `Optional<String> toolsetName`

          - `Optional<BetaToolUseCaller> caller`

            Which party invoked the tool call: the model directly, or a server tool on its behalf.

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaIncompleteServerToolUseBlock`

          - `JsonValue type = "incomplete_server_tool_use"`

          - `String name`

          - `String partialJson`

            The input so far. It can be empty, and it can be invalid JSON.

          - `String toolUseId`

          - `Optional<BetaToolUseCaller> caller`

            Which party invoked the tool call: the model directly, or a server tool on its behalf.

        - `class BetaIncompleteMcpToolUseBlock`

          - `JsonValue type = "incomplete_mcp_tool_use"`

          - `String name`

          - `String partialJson`

            The input so far. It can be empty, and it can be invalid JSON.

          - `String serverName`

          - `String toolUseId`

      - `Optional<List<BetaInputTransformation>> inputTransformations`

        Changes the API made to the request's input before showing it to the model,
        and blocks that failed a binding check but were left unchanged: one entry per
        block, in request order. Two entry types today. `thinking_dropped` — a
        `thinking`, `redacted_thinking` or `connector_text` block from the request's
        `messages` that was removed from the prompt instead of being shown to the
        model because it failed a binding check. `thinking_mismatch_allowed` — a
        `thinking` or `redacted_thinking` block that failed the conversation check
        (the conversation before it differs from the one it was created in, or it
        carries no record of one on a model that requires it) and was shown to the
        model all the same, because that check is not enforced for this request.
        More entry types may be added over time; ignore types you do not recognize.

        Requires `anthropic-beta: thinking-binding-controls-2026-08-01`. Present on
        every such response from a model that supports extended thinking, as `[]`
        when there is no entry to report; without the beta, blocks are removed or
        left in place all the same but nothing is reported. Removed blocks contribute
        nothing to `usage.input_tokens`; blocks left in place count as sent. When
        streaming, the array is final in `message_start`; the final `message_delta`
        event carries it only when a server-side model fallback happened mid-stream,
        in which case it holds the serving model's entries and replaces the one in
        `message_start`.

        - `class BetaThinkingDroppedInputTransformation`

          - `JsonValue type = "thinking_dropped"`

            Always `thinking_dropped` for this entry type.

          - `String path`

            Where the removed block was in your request, as `messages.{i}.content.{j}`:
            `i` indexes the `messages` array you sent and `j` that message's `content`
            array — the same form error messages use.

          - `Reason reason`

            Which binding check removed the block: `model_binding_mismatch` — it was
            created by a model whose reasoning the requested model may not read;
            `prefix_binding_mismatch` — the conversation before it differs from the
            conversation it was created in (the rest of that turn's consecutive thinking
            blocks are removed with it, each with this reason);
            `organization_binding_mismatch` — it was created under a different
            organization (an Anthropic organization, AWS account or Google Cloud project)
            and this organization is not one of its additional organizations;
            `end_user_binding_mismatch` — it was created for a different end user, or
            was removed by the consumer-organization binding. A block that would fail
            several checks reports one reason, in this order of precedence:
            `organization_binding_mismatch`, `end_user_binding_mismatch`,
            `model_binding_mismatch`, `prefix_binding_mismatch`.

            - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

            - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

            - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

            - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

        - `class BetaThinkingMismatchAllowedInputTransformation`

          - `JsonValue type = "thinking_mismatch_allowed"`

            Always `thinking_mismatch_allowed` for this entry type.

          - `String path`

            Where the block is in your request, as `messages.{i}.content.{j}`:
            `i` indexes the `messages` array you sent and `j` that message's `content`
            array — the same form error messages use.

          - `Reason reason`

            Which binding check the block failed; the block was shown to the model all
            the same. Always `prefix_binding_mismatch` today — the conversation before
            the block differs from the conversation it was created in, or the block
            carries no record of one on a model that requires it. Were the check
            enforced for this request, the block would have been removed or the request
            rejected (`thinking.block_binding.prefix_mismatch_behavior`). A removal also
            takes the rest of that turn's consecutive thinking blocks, whereas here each
            block is checked on its own, so `thinking_mismatch_allowed` entries are a
            lower bound on what enforcement would remove.

            - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

            - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

            - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

            - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

  - `class BetaMessageBatchErroredResult`

    - `JsonValue type = "errored"`

    - `BetaErrorResponse error`

      - `JsonValue type = "error"`

      - `BetaError error`

        - `class BetaInvalidRequestError`

          - `JsonValue type = "invalid_request_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaAuthenticationError`

          - `JsonValue type = "authentication_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaBillingError`

          - `JsonValue type = "billing_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaPermissionError`

          - `JsonValue type = "permission_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaNotFoundError`

          - `JsonValue type = "not_found_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaRateLimitError`

          - `JsonValue type = "rate_limit_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaGatewayTimeoutError`

          - `JsonValue type = "timeout_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaApiError`

          - `JsonValue type = "api_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BetaOverloadedError`

          - `JsonValue type = "overloaded_error"`

            The broad category of the error.

          - `String message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `Optional<String> requestId`

  - `class BetaMessageBatchCanceledResult`

    - `JsonValue type = "canceled"`

  - `class BetaMessageBatchExpiredResult`

    - `JsonValue type = "expired"`

### Beta Message Batch Succeeded Result

- `class BetaMessageBatchSucceededResult`

  - `JsonValue type = "succeeded"`

  - `BetaMessage message`

    - `JsonValue type = "message"`

      Object type.

      For Messages, this is always `"message"`.

    - `String id`

      Unique object identifier.

      The format and length of IDs may change over time.

    - `Optional<BetaContainer> container`

      Information about the container used in this request.

      This will be non-null if a container tool (e.g. code execution) was used.

      - `String id`

        Identifier for the container used in this request

      - `OffsetDateTime expiresAt`

        The time at which the container will expire.

        format: date-time

      - `Optional<List<BetaContainerSkill>> skills`

        Skills loaded in the container

        - `Type type`

          Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

          - `ANTHROPIC("anthropic")`

          - `CUSTOM("custom")`

        - `String skillId`

          Skill ID

          minLength: 1, maxLength: 64

        - `String version`

          The resolved version: a skill version ID for custom skills.

          minLength: 1, maxLength: 64

    - `List<BetaContentBlock> content`

      Content generated by the model.

      This is an array of content blocks, each of which has a `type` that determines its shape.

      Example:

      ```json
      [{"type": "text", "text": "Hi, I'm Claude."}]
      ```

      If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

      For example, if the input `messages` were:

      ```json
      [
        {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
        {"role": "assistant", "content": "The best answer is ("}
      ]
      ```

      Then the response `content` might be:

      ```json
      [{"type": "text", "text": "B)"}]
      ```

      - `class BetaTextBlock`

        - `JsonValue type = "text"`

        - `Optional<List<BetaTextCitation>> citations`

          Citations supporting the text block.

          The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

          - `class BetaCitationCharLocation`

            - `JsonValue type = "char_location"`

            - `String citedText`

            - `long documentIndex`

              minimum: 0

            - `Optional<String> documentTitle`

            - `long endCharIndex`

            - `Optional<String> fileId`

            - `long startCharIndex`

              minimum: 0

          - `class BetaCitationPageLocation`

            - `JsonValue type = "page_location"`

            - `String citedText`

            - `long documentIndex`

              minimum: 0

            - `Optional<String> documentTitle`

            - `long endPageNumber`

            - `Optional<String> fileId`

            - `long startPageNumber`

              minimum: 1

          - `class BetaCitationContentBlockLocation`

            - `JsonValue type = "content_block_location"`

            - `String citedText`

              The full text of the cited block range, concatenated.

              Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

            - `long documentIndex`

              minimum: 0

            - `Optional<String> documentTitle`

            - `long endBlockIndex`

              Exclusive 0-based end index of the cited block range in the source's `content` array.

              Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

            - `Optional<String> fileId`

            - `long startBlockIndex`

              0-based index of the first cited block in the source's `content` array.

              minimum: 0

          - `class BetaCitationsWebSearchResultLocation`

            - `JsonValue type = "web_search_result_location"`

            - `String citedText`

            - `String encryptedIndex`

            - `Optional<String> title`

              maxLength: 512

            - `String url`

          - `class BetaCitationSearchResultLocation`

            - `JsonValue type = "search_result_location"`

            - `String citedText`

              The full text of the cited block range, concatenated.

              Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

            - `long endBlockIndex`

              Exclusive 0-based end index of the cited block range in the source's `content` array.

              Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

            - `long searchResultIndex`

              0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

              Counted separately from `document_index`; server-side web search results are not included in this count.

              minimum: 0

            - `String source`

            - `long startBlockIndex`

              0-based index of the first cited block in the source's `content` array.

              minimum: 0

            - `Optional<String> title`

        - `String text`

      - `class BetaThinkingBlock`

        - `JsonValue type = "thinking"`

        - `String signature`

          A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

          This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

          See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

        - `String thinking`

          The text of Claude's thinking process for this block.

      - `class BetaRedactedThinkingBlock`

        - `JsonValue type = "redacted_thinking"`

        - `String data`

          The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

          Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

          See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java#redacted-thinking-blocks) for details.

      - `class BetaToolUseBlock`

        - `JsonValue type = "tool_use"`

        - `String id`

          pattern: ^[a-zA-Z0-9_-]+$

        - `Input input`

        - `String name`

          minLength: 1

        - `Optional<Caller> caller`

          - `class BetaDirectCaller`

            Tool invocation directly from the model.

            - `JsonValue type = "direct"`

          - `class BetaServerToolCaller`

            Tool invocation generated by a server-side tool.

            - `JsonValue type = "code_execution_20250825"`

            - `String toolId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BetaServerToolCaller20260120`

            - `JsonValue type = "code_execution_20260120"`

            - `String toolId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `Optional<String> toolsetName`

          For a toolset member tool_use, the toolset family.

          minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

      - `class BetaServerToolUseBlock`

        - `JsonValue type = "server_tool_use"`

        - `String id`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `Input input`

        - `Name name`

          - `ADVISOR("advisor")`

          - `WEB_SEARCH("web_search")`

          - `WEB_FETCH("web_fetch")`

          - `CODE_EXECUTION("code_execution")`

          - `BASH_CODE_EXECUTION("bash_code_execution")`

          - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

          - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

          - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

        - `Optional<Caller> caller`

          - `class BetaDirectCaller`

            Tool invocation directly from the model.

          - `class BetaServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class BetaServerToolCaller20260120`

      - `class BetaWebSearchToolResultBlock`

        - `JsonValue type = "web_search_tool_result"`

        - `BetaWebSearchToolResultBlockContent content`

          - `class BetaWebSearchToolResultError`

            - `JsonValue type = "web_search_tool_result_error"`

            - `BetaWebSearchToolResultErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `UNAVAILABLE("unavailable")`

              - `MAX_USES_EXCEEDED("max_uses_exceeded")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `QUERY_TOO_LONG("query_too_long")`

              - `REQUEST_TOO_LARGE("request_too_large")`

          - `List<BetaWebSearchResultBlock>`

            - `JsonValue type = "web_search_result"`

            - `String encryptedContent`

            - `Optional<String> pageAge`

            - `String title`

            - `String url`

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `Optional<Caller> caller`

          - `class BetaDirectCaller`

            Tool invocation directly from the model.

          - `class BetaServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class BetaServerToolCaller20260120`

      - `class BetaWebFetchToolResultBlock`

        - `JsonValue type = "web_fetch_tool_result"`

        - `Content content`

          - `class BetaWebFetchToolResultErrorBlock`

            - `JsonValue type = "web_fetch_tool_result_error"`

            - `BetaWebFetchToolResultErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `URL_TOO_LONG("url_too_long")`

              - `URL_NOT_ALLOWED("url_not_allowed")`

              - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

              - `URL_NOT_ACCESSIBLE("url_not_accessible")`

              - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `MAX_USES_EXCEEDED("max_uses_exceeded")`

              - `UNAVAILABLE("unavailable")`

              - `CONTENT_TOO_LARGE("content_too_large")`

          - `class BetaWebFetchBlock`

            - `JsonValue type = "web_fetch_result"`

            - `BetaDocumentBlock content`

              - `JsonValue type = "document"`

              - `Optional<BetaCitationConfig> citations`

                Citation configuration for the document

                - `boolean enabled`

              - `Source source`

                - `class BetaBase64PdfSource`

                  - `JsonValue type = "base64"`

                  - `String data`

                    format: byte

                  - `JsonValue mediaType = "application/pdf"`

                - `class BetaPlainTextSource`

                  - `JsonValue type = "text"`

                  - `String data`

                  - `JsonValue mediaType = "text/plain"`

              - `Optional<String> title`

                The title of the document

            - `Optional<String> retrievedAt`

              ISO 8601 timestamp when the content was retrieved

            - `String url`

              Fetched content URL

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `Optional<Caller> caller`

          - `class BetaDirectCaller`

            Tool invocation directly from the model.

          - `class BetaServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class BetaServerToolCaller20260120`

      - `class BetaAdvisorToolResultBlock`

        - `JsonValue type = "advisor_tool_result"`

        - `Content content`

          - `class BetaAdvisorToolResultError`

            - `JsonValue type = "advisor_tool_result_error"`

            - `ErrorCode errorCode`

              - `MAX_USES_EXCEEDED("max_uses_exceeded")`

              - `PROMPT_TOO_LONG("prompt_too_long")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `OVERLOADED("overloaded")`

              - `UNAVAILABLE("unavailable")`

              - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `MODEL_NOT_FOUND("model_not_found")`

          - `class BetaAdvisorResultBlock`

            - `JsonValue type = "advisor_result"`

            - `Optional<String> stopReason`

              The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`). `max_tokens` indicates the advisor's output was truncated at the tool's `max_tokens` value or the advisor model's policy cap.

            - `String text`

          - `class BetaAdvisorRedactedResultBlock`

            - `JsonValue type = "advisor_redacted_result"`

            - `String encryptedContent`

              Opaque blob containing the advisor's output. Round-trip verbatim; do not inspect or modify.

            - `Optional<String> stopReason`

              The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`).

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BetaCodeExecutionToolResultBlock`

        - `JsonValue type = "code_execution_tool_result"`

        - `BetaCodeExecutionToolResultBlockContent content`

          - `class BetaCodeExecutionToolResultError`

            - `JsonValue type = "code_execution_tool_result_error"`

            - `BetaCodeExecutionToolResultErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `UNAVAILABLE("unavailable")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

          - `class BetaCodeExecutionResultBlock`

            - `JsonValue type = "code_execution_result"`

            - `List<BetaCodeExecutionOutputBlock> content`

              - `JsonValue type = "code_execution_output"`

              - `String fileId`

            - `long returnCode`

            - `String stderr`

            - `String stdout`

          - `class BetaEncryptedCodeExecutionResultBlock`

            The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

            The API returns this block in place of `code_execution_result` when the code called the web search tool.

            See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=java) to learn more about programmatic tool calling.

            - `JsonValue type = "encrypted_code_execution_result"`

            - `List<BetaCodeExecutionOutputBlock> content`

              - `JsonValue type = "code_execution_output"`

              - `String fileId`

            - `String encryptedStdout`

            - `long returnCode`

            - `String stderr`

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BetaBashCodeExecutionToolResultBlock`

        - `JsonValue type = "bash_code_execution_tool_result"`

        - `Content content`

          - `class BetaBashCodeExecutionToolResultError`

            - `JsonValue type = "bash_code_execution_tool_result_error"`

            - `ErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `UNAVAILABLE("unavailable")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

          - `class BetaBashCodeExecutionResultBlock`

            - `JsonValue type = "bash_code_execution_result"`

            - `List<BetaBashCodeExecutionOutputBlock> content`

              - `JsonValue type = "bash_code_execution_output"`

              - `String fileId`

            - `long returnCode`

            - `String stderr`

            - `String stdout`

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BetaTextEditorCodeExecutionToolResultBlock`

        - `JsonValue type = "text_editor_code_execution_tool_result"`

        - `Content content`

          - `class BetaTextEditorCodeExecutionToolResultError`

            - `JsonValue type = "text_editor_code_execution_tool_result_error"`

            - `ErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `UNAVAILABLE("unavailable")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `FILE_NOT_FOUND("file_not_found")`

            - `Optional<String> errorMessage`

          - `class BetaTextEditorCodeExecutionViewResultBlock`

            - `JsonValue type = "text_editor_code_execution_view_result"`

            - `String content`

            - `FileType fileType`

              - `TEXT("text")`

              - `IMAGE("image")`

              - `PDF("pdf")`

            - `Optional<Long> numLines`

            - `Optional<Long> startLine`

            - `Optional<Long> totalLines`

          - `class BetaTextEditorCodeExecutionCreateResultBlock`

            - `JsonValue type = "text_editor_code_execution_create_result"`

            - `boolean isFileUpdate`

          - `class BetaTextEditorCodeExecutionStrReplaceResultBlock`

            - `JsonValue type = "text_editor_code_execution_str_replace_result"`

            - `Optional<List<String>> lines`

            - `Optional<Long> newLines`

            - `Optional<Long> newStart`

            - `Optional<Long> oldLines`

            - `Optional<Long> oldStart`

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BetaToolSearchToolResultBlock`

        - `JsonValue type = "tool_search_tool_result"`

        - `Content content`

          - `class BetaToolSearchToolResultError`

            - `JsonValue type = "tool_search_tool_result_error"`

            - `ErrorCode errorCode`

              - `INVALID_TOOL_INPUT("invalid_tool_input")`

              - `UNAVAILABLE("unavailable")`

              - `TOO_MANY_REQUESTS("too_many_requests")`

              - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

            - `Optional<String> errorMessage`

          - `class BetaToolSearchToolSearchResultBlock`

            - `JsonValue type = "tool_search_tool_search_result"`

            - `List<BetaToolReferenceBlock> toolReferences`

              - `JsonValue type = "tool_reference"`

              - `String toolName`

                minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

        - `String toolUseId`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BetaMcpToolUseBlock`

        - `JsonValue type = "mcp_tool_use"`

        - `String id`

          pattern: ^[a-zA-Z0-9_-]+$

        - `Input input`

        - `String name`

          The name of the MCP tool

        - `String serverName`

          The name of the MCP server

      - `class BetaMcpToolResultBlock`

        - `JsonValue type = "mcp_tool_result"`

        - `Content content`

          - `String`

          - `List<BetaMcpToolResultContent>`

            - `class BetaTextBlock`

            - `class BetaMcpToolResultImageBlock`

              An image that an MCP tool returned. A `text` block takes the place of an image that is left out.

              - `JsonValue type = "image"`

              - `Source source`

                The image's media type and base64 data.

                - `class BetaBase64ImageSource`

                  - `JsonValue type = "base64"`

                  - `String data`

                    format: byte

                  - `MediaType mediaType`

                    - `IMAGE_JPEG("image/jpeg")`

                    - `IMAGE_PNG("image/png")`

                    - `IMAGE_GIF("image/gif")`

                    - `IMAGE_WEBP("image/webp")`

        - `boolean isError`

        - `String toolUseId`

          pattern: ^[a-zA-Z0-9_-]+$

      - `class BetaContainerUploadBlock`

        Response model for a file uploaded to the container.

        - `JsonValue type = "container_upload"`

        - `String fileId`

      - `class BetaCompactionBlock`

        A summary that stands in for the messages it summarizes.

        A block that carries a `signature` (the compact-2026-09-04 beta) never has
        null content. A block without a `signature` has null content when no
        summary was produced. A block with null content can be sent back as
        returned, and the server ignores it.

        - `JsonValue type = "compaction"`

        - `Optional<String> content`

          The summary text, or null when no summary was produced. Never null on a block that carries a `signature`.

        - `Optional<String> encryptedContent`

          Opaque metadata from prior compaction, to be round-tripped verbatim

        - `Optional<String> signature`

          Signature over the summary, to be sent back with the block verbatim

        - `Optional<List<ToolChange>> toolChanges`

          Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that take the request's `tools` to the tool set in effect when the summarized messages end. Absent, never `[]`, when those messages held no tool block or the server did not record the changes. The request's `tools` then apply after the summary, and a caller that still needs the changes sends them itself in a `role: "system"` message after the block. Send the block back unchanged. `null` and `[]` sent back mean absent.

          - `class BetaResponseToolAdditionBlock`

            An entry of a `compaction` block's `tool_changes`: a tool the
            compacted range made available, as a reference to a `tools` entry or
            MCP toolset, or as the tool definition in effect at the end of the
            range, by value. Send it back unchanged.

            - `JsonValue type = "tool_addition"`

            - `Tool tool`

              The tool made available: a reference to a `tools` entry or MCP toolset, or a `tool_definition` carrying the definition by value.

              - `class BetaResponseToolChangeToolReference`

                Reference to a single tool, by the name the model uses to call it, as
                a `compaction` block's `tool_changes` entry reports it: a tool
                declared in `tools` or defined by an earlier `tool_addition` block.
                Send it back unchanged with the block.

                - `JsonValue type = "tool_reference"`

                - `String name`

              - `class BetaResponseToolChangeMcpToolReference`

                Reference to a single MCP tool, by its server and its name on that
                server, as a `compaction` block's `tool_changes` entry reports it.
                Send it back unchanged with the block.

                - `JsonValue type = "mcp_tool_reference"`

                - `String name`

                - `String serverName`

              - `class BetaResponseToolChangeMcpToolsetReference`

                Reference to every tool in the named MCP server's toolset, as a
                `compaction` block's `tool_changes` entry reports it. Send it back
                unchanged with the block.

                - `JsonValue type = "mcp_toolset_reference"`

                - `String serverName`

              - `class BetaToolChangeToolDefinition`

                A tool defined by value, as a `compaction` block's `tool_changes` entry
                reports it: `definition` is the tool's definition as it was sent, in the
                form of a `tools` entry, without `cache_control`. Send it back unchanged
                with the block.

                - `JsonValue type = "tool_definition"`

                - `BetaResponseToolUnion definition`

                  - `class BetaResponseTool`

                    A custom tool definition, as sent.

                    - `Optional<Type> type`

                    - `BetaResponseToolInputSchema inputSchema`

                      [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                      This defines the shape of the `input` that your tool accepts and that the model will produce.

                      - `JsonValue type = "object"`

                      - `Optional<Properties> properties`

                      - `Optional<List<String>> required`

                    - `String name`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                      minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<String> description`

                      Description of what this tool does.

                      Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                    - `Optional<Boolean> eagerInputStreaming`

                      Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolBash20241022`

                    - `JsonValue type = "bash_20241022"`

                    - `JsonValue name = "bash"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                      - `JsonValue type = "ephemeral"`

                      - `Optional<Ttl> ttl`

                        The time-to-live for the cache control breakpoint.

                        This may be one the following values:

                        - `5m`: 5 minutes
                        - `1h`: 1 hour

                        Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                        - `TTL_5M("5m")`

                        - `TTL_1H("1h")`

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolBash20250124`

                    - `JsonValue type = "bash_20250124"`

                    - `JsonValue name = "bash"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaCodeExecutionTool20250522`

                    - `JsonValue type = "code_execution_20250522"`

                    - `JsonValue name = "code_execution"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaCodeExecutionTool20250825`

                    - `JsonValue type = "code_execution_20250825"`

                    - `JsonValue name = "code_execution"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaCodeExecutionTool20260120`

                    A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                    REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                    See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

                    - `JsonValue type = "code_execution_20260120"`

                    - `JsonValue name = "code_execution"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaCodeExecutionTool20260521`

                    Code execution tool with REPL state persistence.

                    - `JsonValue type = "code_execution_20260521"`

                    - `JsonValue name = "code_execution"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaBrowserToolset20260801`

                    The browser toolset: a single `tools[]` entry (carrying no
                    `name`) that declares the browser tool family. The model is served
                    the family's tool with any members disabled via `configs` removed
                    from its schema.

                    - `JsonValue type = "browser_toolset_20260801"`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaBrowserToolsetConfigs> configs`

                      Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                      - `Optional<BetaBrowserTypeConfig> type`

                        `type`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserCloseTabConfig> closeTab`

                        `close_tab`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserDoubleClickConfig> doubleClick`

                        `double_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserFileUploadConfig> fileUpload`

                        `file_upload`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserFindConfig> find`

                        `find`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserFormInputConfig> formInput`

                        `form_input`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserGetPageTextConfig> getPageText`

                        `get_page_text`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserHoldKeyConfig> holdKey`

                        `hold_key`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserHoverConfig> hover`

                        `hover`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserJavascriptExecConfig> javascriptExec`

                        `javascript_exec`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserKeyConfig> key`

                        `key`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserLeftClickConfig> leftClick`

                        `left_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserLeftClickDragConfig> leftClickDrag`

                        `left_click_drag`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserLeftMouseDownConfig> leftMouseDown`

                        `left_mouse_down`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserLeftMouseUpConfig> leftMouseUp`

                        `left_mouse_up`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserListTabsConfig> listTabs`

                        `list_tabs`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserMiddleClickConfig> middleClick`

                        `middle_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserMouseMoveConfig> mouseMove`

                        `mouse_move`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserNavigateConfig> navigate`

                        `navigate`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserNewTabConfig> newTab`

                        `new_tab`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserReadConsoleConfig> readConsole`

                        `read_console`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserReadNetworkConfig> readNetwork`

                        `read_network`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserReadPageConfig> readPage`

                        `read_page`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserRightClickConfig> rightClick`

                        `right_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserScreenshotConfig> screenshot`

                        `screenshot`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserScrollConfig> scroll`

                        `scroll`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserScrollToConfig> scrollTo`

                        `scroll_to`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserSwitchTabConfig> switchTab`

                        `switch_tab`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserTripleClickConfig> tripleClick`

                        `triple_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserWaitConfig> wait`

                        `wait`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaBrowserZoomConfig> zoom`

                        `zoom`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                  - `class BetaToolComputerUse20241022`

                    - `JsonValue type = "computer_20241022"`

                    - `long displayHeightPx`

                      The height of the display in pixels.

                      minimum: 1

                    - `long displayWidthPx`

                      The width of the display in pixels.

                      minimum: 1

                    - `JsonValue name = "computer"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> displayNumber`

                      The X11 display number (e.g. 0, 1) for the display.

                      minimum: 0

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaMemoryTool20250818`

                    - `JsonValue type = "memory_20250818"`

                    - `JsonValue name = "memory"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolComputerUse20250124`

                    - `JsonValue type = "computer_20250124"`

                    - `long displayHeightPx`

                      The height of the display in pixels.

                      minimum: 1

                    - `long displayWidthPx`

                      The width of the display in pixels.

                      minimum: 1

                    - `JsonValue name = "computer"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> displayNumber`

                      The X11 display number (e.g. 0, 1) for the display.

                      minimum: 0

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolTextEditor20241022`

                    - `JsonValue type = "text_editor_20241022"`

                    - `JsonValue name = "str_replace_editor"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolComputerUse20251124`

                    - `JsonValue type = "computer_20251124"`

                    - `long displayHeightPx`

                      The height of the display in pixels.

                      minimum: 1

                    - `long displayWidthPx`

                      The width of the display in pixels.

                      minimum: 1

                    - `JsonValue name = "computer"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> displayNumber`

                      The X11 display number (e.g. 0, 1) for the display.

                      minimum: 0

                    - `Optional<Boolean> enableZoom`

                      Whether to enable an action to take a zoomed-in screenshot of the screen.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaComputerToolset20260801`

                    The computer toolset: a single `tools[]` entry (carrying no
                    `name`) that declares the computer tool family. The model is
                    served the family's tool with any members disabled via `configs`
                    removed from its schema. Every member is enabled by default, zoom
                    included. The single-tool options `display_number` and
                    `enable_zoom` are not fields of a toolset entry — it carries only
                    `type`, `configs`, and `cache_control`; zoom is controlled
                    via `configs.zoom.enabled`.

                    - `JsonValue type = "computer_toolset_20260801"`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaComputerToolsetConfigs> configs`

                      Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                      - `Optional<BetaComputerTypeConfig> type`

                        `type`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerCursorPositionConfig> cursorPosition`

                        `cursor_position`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerDoubleClickConfig> doubleClick`

                        `double_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerHoldKeyConfig> holdKey`

                        `hold_key`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerKeyConfig> key`

                        `key`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerLeftClickConfig> leftClick`

                        `left_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerLeftClickDragConfig> leftClickDrag`

                        `left_click_drag`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerLeftMouseDownConfig> leftMouseDown`

                        `left_mouse_down`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerLeftMouseUpConfig> leftMouseUp`

                        `left_mouse_up`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerMiddleClickConfig> middleClick`

                        `middle_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerMouseMoveConfig> mouseMove`

                        `mouse_move`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerRightClickConfig> rightClick`

                        `right_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerScreenshotConfig> screenshot`

                        `screenshot`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerScrollConfig> scroll`

                        `scroll`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerTripleClickConfig> tripleClick`

                        `triple_click`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerWaitConfig> wait`

                        `wait`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `Optional<BetaComputerZoomConfig> zoom`

                        `zoom`'s config overrides.

                        - `Optional<Boolean> deferLoading`

                          Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                        - `Optional<Boolean> enabled`

                          Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                  - `class BetaToolTextEditor20250124`

                    - `JsonValue type = "text_editor_20250124"`

                    - `JsonValue name = "str_replace_editor"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolTextEditor20250429`

                    - `JsonValue type = "text_editor_20250429"`

                    - `JsonValue name = "str_replace_based_edit_tool"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolTextEditor20250728`

                    - `JsonValue type = "text_editor_20250728"`

                    - `JsonValue name = "str_replace_based_edit_tool"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<List<InputExample>> inputExamples`

                    - `Optional<Long> maxCharacters`

                      Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaWebSearchTool20250305`

                    - `JsonValue type = "web_search_20250305"`

                    - `JsonValue name = "web_search"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                    - `Optional<List<String>> blockedDomains`

                      If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaUserLocation> userLocation`

                      Parameters for the user's location. Used to provide more relevant search results.

                      - `JsonValue type = "approximate"`

                      - `Optional<String> city`

                        The city of the user.

                        minLength: 1, maxLength: 255

                      - `Optional<String> country`

                        The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                        minLength: 2, maxLength: 2

                      - `Optional<String> region`

                        The region of the user.

                        minLength: 1, maxLength: 255

                      - `Optional<String> timezone`

                        The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                        minLength: 1, maxLength: 255

                  - `class BetaWebFetchTool20250910`

                    - `JsonValue type = "web_fetch_20250910"`

                    - `JsonValue name = "web_fetch"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      List of domains to allow fetching from

                    - `Optional<List<String>> blockedDomains`

                      List of domains to block fetching from

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaCitationsConfigParam> citations`

                      Citations configuration for fetched documents. Citations are disabled by default.

                      - `Optional<Boolean> enabled`

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxContentTokens`

                      Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                      minimum: 1

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaWebFetchUrlSources> urlSources`

                      Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `Optional<ClientToolResults> clientToolResults`

                        Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                        - `class BetaWebFetchUrlSourceAll`

                          The `url_sources` variant under which a source contributes in
                          full: every result of the tool filter's source, or all user input.

                          - `JsonValue type = "all"`

                        - `class BetaWebFetchUrlSourceNone`

                          The `url_sources` variant under which a source contributes nothing:
                          no result of the tool filter's source, or no user input.

                          - `JsonValue type = "none"`

                        - `class BetaWebFetchUrlSourceOnly`

                          The tool filter variant under which only the named tools' results
                          contribute.

                          - `JsonValue type = "only"`

                          - `List<BetaWebFetchUrlSourceToolReference> tools`

                            - `JsonValue type = "tool_reference"`

                            - `String name`

                        - `class BetaWebFetchUrlSourceExcept`

                          The tool filter variant under which every result but the named
                          tools' contributes.

                          - `JsonValue type = "except"`

                          - `List<BetaWebFetchUrlSourceToolReference> tools`

                            - `JsonValue type = "tool_reference"`

                            - `String name`

                      - `Optional<ServerToolResults> serverToolResults`

                        Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                        - `class BetaWebFetchUrlSourceAll`

                          The `url_sources` variant under which a source contributes in
                          full: every result of the tool filter's source, or all user input.

                        - `class BetaWebFetchUrlSourceNone`

                          The `url_sources` variant under which a source contributes nothing:
                          no result of the tool filter's source, or no user input.

                        - `class BetaWebFetchUrlSourceOnly`

                          The tool filter variant under which only the named tools' results
                          contribute.

                        - `class BetaWebFetchUrlSourceExcept`

                          The tool filter variant under which every result but the named
                          tools' contributes.

                      - `Optional<UserInput> userInput`

                        Whether URLs in user messages are fetchable: "all" or "none".

                        - `class BetaWebFetchUrlSourceAll`

                          The `url_sources` variant under which a source contributes in
                          full: every result of the tool filter's source, or all user input.

                        - `class BetaWebFetchUrlSourceNone`

                          The `url_sources` variant under which a source contributes nothing:
                          no result of the tool filter's source, or no user input.

                  - `class BetaWebSearchTool20260209`

                    - `JsonValue type = "web_search_20260209"`

                    - `JsonValue name = "web_search"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                    - `Optional<List<String>> blockedDomains`

                      If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaUserLocation> userLocation`

                      Parameters for the user's location. Used to provide more relevant search results.

                  - `class BetaWebFetchTool20260209`

                    - `JsonValue type = "web_fetch_20260209"`

                    - `JsonValue name = "web_fetch"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      List of domains to allow fetching from

                    - `Optional<List<String>> blockedDomains`

                      List of domains to block fetching from

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaCitationsConfigParam> citations`

                      Citations configuration for fetched documents. Citations are disabled by default.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxContentTokens`

                      Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                      minimum: 1

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaWebFetchUrlSources> urlSources`

                      Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                  - `class BetaWebFetchTool20260309`

                    Web fetch tool with use_cache parameter for bypassing cached content.

                    - `JsonValue type = "web_fetch_20260309"`

                    - `JsonValue name = "web_fetch"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      List of domains to allow fetching from

                    - `Optional<List<String>> blockedDomains`

                      List of domains to block fetching from

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaCitationsConfigParam> citations`

                      Citations configuration for fetched documents. Citations are disabled by default.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxContentTokens`

                      Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                      minimum: 1

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaWebFetchUrlSources> urlSources`

                      Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                    - `Optional<Boolean> useCache`

                      Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                  - `class BetaWebSearchTool20260318`

                    - `JsonValue type = "web_search_20260318"`

                    - `JsonValue name = "web_search"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                    - `Optional<List<String>> blockedDomains`

                      If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<ResponseInclusion> responseInclusion`

                      How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                      - `FULL("full")`

                      - `EXCLUDED("excluded")`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaUserLocation> userLocation`

                      Parameters for the user's location. Used to provide more relevant search results.

                  - `class BetaWebFetchTool20260318`

                    - `JsonValue type = "web_fetch_20260318"`

                    - `JsonValue name = "web_fetch"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<List<String>> allowedDomains`

                      List of domains to allow fetching from

                    - `Optional<List<String>> blockedDomains`

                      List of domains to block fetching from

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaCitationsConfigParam> citations`

                      Citations configuration for fetched documents. Citations are disabled by default.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxContentTokens`

                      Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                      minimum: 1

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<ResponseInclusion> responseInclusion`

                      How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                      - `FULL("full")`

                      - `EXCLUDED("excluded")`

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                    - `Optional<BetaWebFetchUrlSources> urlSources`

                      Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                    - `Optional<Boolean> useCache`

                      Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                  - `class BetaAdvisorTool20260301`

                    - `JsonValue type = "advisor_20260301"`

                    - `Model model`

                      The model that will complete your prompt.

                      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                      - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

                        Powerful intelligence for coding, knowledge work, and long-running agents

                      - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

                        Efficient model for coding and agents

                      - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

                        Built for the most ambitious work in coding, enterprise workflows, and the sciences

                      - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

                        Built for the most demanding cybersecurity and life sciences research, available through verification programs

                      - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

                        Fastest model for high-volume, real-time tasks

                      - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

                        Efficient model for coding and agents

                      - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

                        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                      - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

                        Powerful intelligence for coding, knowledge work, and long-running agents

                      - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

                        Our most capable model for cybersecurity and biology research, available through trusted access programs

                      - `CLAUDE_SONNET_5("claude-sonnet-5")`

                        Efficient model for coding and agents

                      - `CLAUDE_FABLE_5("claude-fable-5")`

                        Next generation of intelligence for the hardest knowledge work and coding problems

                      - `CLAUDE_MYTHOS_5("claude-mythos-5")`

                        Most capable model for cybersecurity and biology research

                      - `CLAUDE_OPUS_5("claude-opus-5")`

                        Powerful intelligence for long-running agents and coding

                      - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

                        Powerful intelligence for long-running agents and coding

                      - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

                        Powerful intelligence for long-running agents and coding

                      - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

                        Powerful intelligence for long-running agents and coding

                      - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

                        Best combination of speed and intelligence

                      - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

                      - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

                      - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

                        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                        Powerful intelligence for long-running agents and coding

                      - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

                        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                        Powerful intelligence for long-running agents and coding

                    - `JsonValue name = "advisor"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<BetaCacheControlEphemeral> caching`

                      Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Long> maxTokens`

                      Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                      minimum: 1024

                    - `Optional<Long> maxUses`

                      Maximum number of times the tool can be used in the API request.

                      minimum: 1

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolSearchToolBm25_20251119`

                    - `Type type`

                      - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

                      - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

                    - `JsonValue name = "tool_search_tool_bm25"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaToolSearchToolRegex20251119`

                    - `Type type`

                      - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

                      - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

                    - `JsonValue name = "tool_search_tool_regex"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<List<AllowedCaller>> allowedCallers`

                      - `DIRECT("direct")`

                      - `CODE_EXECUTION_20250825("code_execution_20250825")`

                      - `CODE_EXECUTION_20260120("code_execution_20260120")`

                      - `CODE_EXECUTION_20260521("code_execution_20260521")`

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Boolean> deferLoading`

                      If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                    - `Optional<Boolean> strict`

                      When true, guarantees schema validation on tool names and inputs

                  - `class BetaMcpToolset`

                    Configuration for a group of tools from an MCP server.

                    Allows configuring enabled status and defer_loading for all tools
                    from an MCP server, with optional per-tool overrides.

                    - `JsonValue type = "mcp_toolset"`

                    - `String mcpServerName`

                      Name of the MCP server to configure tools for

                      minLength: 1, maxLength: 255

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Configs> configs`

                      Configuration overrides for specific tools, keyed by tool name

                      - `Optional<Boolean> deferLoading`

                      - `Optional<Boolean> enabled`

                    - `Optional<BetaMcpToolDefaultConfig> defaultConfig`

                      Default configuration applied to all tools from this server

                      - `Optional<Boolean> deferLoading`

                      - `Optional<Boolean> enabled`

                    - `Optional<List<BetaMcpToolParam>> tools`

                      The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                      - `InputSchema inputSchema`

                        The tool's input schema as the MCP server lists it, verbatim.

                      - `String name`

                        The tool's name as the MCP server lists it (not prefixed with the server name).

                        minLength: 1

                      - `Optional<String> description`

                        The tool's description as the MCP server lists it.

                  - `class BetaWaitTool20261101`

                    The tool that the model calls when it has nothing to do until a running
                    tool call has a result.

                    Declare it from the first request of a conversation, so that `tools` does not
                    change midway. A request must declare it once `messages` holds a `tool_result`
                    whose `status` is `running`, or a later result for the same call.

                    The API does not wait. After a `wait` call, send your next request when a
                    result is ready, or when any `timeout_seconds` in the `wait` call's input or
                    your `max_wait_seconds` has passed. In that request, answer the `wait` call
                    with a `tool_result` of its own, and send each ready result as a `tool_result`
                    with the `tool_use_id` of the call that it belongs to.

                    - `JsonValue type = "wait_20261101"`

                    - `JsonValue name = "wait"`

                      Name of the tool.

                      This is how the tool will be called by the model and in `tool_use` blocks.

                    - `Optional<BetaCacheControlEphemeral> cacheControl`

                      Create a cache control breakpoint at this content block.

                    - `Optional<Long> maxWaitSeconds`

                      The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                      minimum: 1, maximum: 86400

          - `class BetaResponseToolRemovalBlock`

            An entry of a `compaction` block's `tool_changes`: a tool of the
            request's `tools` (or an MCP tool or toolset) that the compacted range
            withdrew. Send it back unchanged.

            - `JsonValue type = "tool_removal"`

            - `Tool tool`

              A reference to the withdrawn `tools` entry, MCP tool or MCP toolset.

              - `class BetaResponseToolChangeToolReference`

                Reference to a single tool, by the name the model uses to call it, as
                a `compaction` block's `tool_changes` entry reports it: a tool
                declared in `tools` or defined by an earlier `tool_addition` block.
                Send it back unchanged with the block.

              - `class BetaResponseToolChangeMcpToolReference`

                Reference to a single MCP tool, by its server and its name on that
                server, as a `compaction` block's `tool_changes` entry reports it.
                Send it back unchanged with the block.

              - `class BetaResponseToolChangeMcpToolsetReference`

                Reference to every tool in the named MCP server's toolset, as a
                `compaction` block's `tool_changes` entry reports it. Send it back
                unchanged with the block.

      - `class BetaFallbackBlock`

        Marks the point in `content` where one model's output gives way to the next.

        One block appears per hop where a preceding model actually ran this turn and
        declined. A turn where no preceding model ran and declined has no such
        boundary and carries no block — the signal for whether a fallback model
        served the response is the presence of a `fallback_message` entry in
        `usage.iterations`, not this block.

        The block is treated like a server-tool content block for streaming: it
        arrives via the standard `content_block_start` / `content_block_stop`
        pair and carries no deltas.

        - `JsonValue type = "fallback"`

        - `BetaFallbackInfo from`

          The model whose output ends at this point — the model that declined at this hop. When the declining hop is the requested model, its `model` echoes the top-level `model` string the caller sent (alias or canonical); when the declining hop is a fallback model, its `model` is that model's canonical id.

          - `Model model`

            The model that will complete your prompt.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `BetaFallbackInfo to`

          The fallback model producing the content that follows this block. Its `model` is always the canonical id.

        - `BetaFallbackRefusalTrigger trigger`

          What caused the `from` model to hand over at this hop.

          - `JsonValue type = "refusal"`

          - `Optional<Category> category`

            The policy category that triggered the `from` model's refusal at this hop. `null` when the refusal doesn't map to a named category. Same vocabulary as `stop_details.category`.

            - `CYBER("cyber")`

              The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

            - `BIO("bio")`

              The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

            - `FRONTIER_LLM("frontier_llm")`

              The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

            - `REASONING_EXTRACTION("reasoning_extraction")`

              The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

            - `GENERAL_HARMS("general_harms")`

              The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

            - `CRYPTANALYSIS("cryptanalysis")`

              The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

      - `class BetaMcpToolListingBlock`

        The tool listing the server fetched from an MCP server while producing
        this response. Send the assistant message back unchanged, this block
        included, so later requests use this listing instead of asking the MCP
        server again.

        - `JsonValue type = "mcp_tool_listing"`

        - `String mcpServerName`

        - `List<BetaMcpTool> tools`

          - `InputSchema inputSchema`

          - `String name`

          - `Optional<String> description`

    - `Optional<BetaContextManagementResponse> contextManagement`

      Context management response.

      Information about context management strategies applied during the request.

      - `List<AppliedEdit> appliedEdits`

        List of context management edits that were applied.

        - `class BetaClearToolUses20250919EditResponse`

          - `JsonValue type = "clear_tool_uses_20250919"`

            The type of context management edit applied.

          - `long clearedInputTokens`

            Number of input tokens cleared by this edit.

            minimum: 0

          - `long clearedToolUses`

            Number of tool uses that were cleared.

            minimum: 0

        - `class BetaClearThinking20251015EditResponse`

          - `JsonValue type = "clear_thinking_20251015"`

            The type of context management edit applied.

          - `long clearedInputTokens`

            Number of input tokens cleared by this edit.

            minimum: 0

          - `long clearedThinkingTurns`

            Number of thinking turns that were cleared.

            minimum: 0

    - `Optional<BetaDiagnostics> diagnostics`

      Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

      - `Optional<BetaCacheMissReason> cacheMissReason`

        Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

        - `class BetaCacheMissModelChanged`

          A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "model_changed"`

          - `long cacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class BetaCacheMissSystemChanged`

          A `cache_miss_reason` for a request whose `system` differs from the previous request's.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "system_changed"`

          - `long cacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class BetaCacheMissToolsChanged`

          A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "tools_changed"`

          - `long cacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class BetaCacheMissMessagesChanged`

          A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "messages_changed"`

          - `long cacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class BetaCacheMissPreviousMessageNotFound`

          A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

          This doesn't mean that this request changed.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "previous_message_not_found"`

        - `class BetaCacheMissUnavailable`

          A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

          This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonValue type = "unavailable"`

    - `Model model`

      The model that will complete your prompt.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

    - `JsonValue role = "assistant"`

      Conversational role of the generated message.

      This will always be `"assistant"`.

    - `Optional<BetaStopDetails> stopDetails`

      Structured information about why model output stopped.

      This is `null` when the `stop_reason` has no additional detail to report.

      - `class BetaRefusalStopDetails`

        Structured information about a refusal.

        - `JsonValue type = "refusal"`

        - `Optional<Category> category`

          The policy category that triggered the refusal.

          `null` when the refusal doesn't map to a named category.

          - `CYBER("cyber")`

            The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

          - `BIO("bio")`

            The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

          - `FRONTIER_LLM("frontier_llm")`

            The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

          - `REASONING_EXTRACTION("reasoning_extraction")`

            The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

          - `GENERAL_HARMS("general_harms")`

            The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

          - `CRYPTANALYSIS("cryptanalysis")`

            The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

        - `Optional<String> explanation`

          Human-readable explanation of the refusal.

          This text is not guaranteed to be stable. `null` when no explanation is available for the category.

        - `Optional<String> fallbackCreditToken`

          Opaque code that refunds the cache-miss cost when retrying this refused
          request on the fallback model. Pass it as `fallback_credit_token` on the
          retry request. Expires 5 minutes after the refusal.

          The retry is sent either with the same request body (`system`, `messages`,
          `tools`, and other render-shaping fields), or with the same body plus one
          appended `assistant` message whose content is the partial text (with any
          trailing whitespace stripped from the final text block) and paired
          server-tool blocks from this refusal — which also authorizes that
          appended turn as an assistant-prefill continuation on models that otherwise
          disallow prefill. A token minted mid-server-tool-loop whose partial content
          was continuable may only be redeemed the second way — if a same-body retry
          is rejected with a 400 saying the token must be redeemed by continuing the
          partial response, retry the second way instead. Either way: same workspace,
          same platform; a mismatch is a 400. Resending a token for an already-warm
          prefix is permitted but yields no additional credit.

          `null` when the refused model isn't eligible for a fallback credit.

        - `Optional<Boolean> fallbackHasPrefillClaim`

          Whether the accompanying `fallback_credit_token` may be redeemed with the
          appended-assistant retry form. Only set when `fallback_credit_token` is
          present.

          `true`: retry by resending the same request body plus one appended
          `assistant` message whose content is this response's `content` with any
          trailing whitespace stripped from the final text block and unpaired
          `tool_use` blocks omitted (the same appended-turn shape described on
          `fallback_credit_token`), with the token attached. `false`: retry by
          resending the original request body unchanged, with the token attached —
          the appended-assistant form is not available for this refusal (no
          continuable partial content, or the request uses `output_format` or a
          `tool_choice` that forces tool use). One exception: when the request used
          `output_format` or a forced `tool_choice` and the refusal arrived after
          server tools (including MCP connector tools) had already executed, the
          token may not be redeemable by either retry form; if the exact-body retry
          is then rejected with a 400 saying the token must be redeemed by
          continuing the partial response, discard the token and retry without it.

          Advisory: if an appended-assistant retry is rejected with a 400 despite
          `true`, fall back to resending the original request body with the token.

        - `Optional<String> recommendedModel`

          The server's suggested retry target for this refusal. Populated when a fallback attempt could not be made (the fallback model's rate limit was exhausted, or it was overloaded); names the fallback model the caller can retry directly. Null otherwise.

        - `Optional<BetaRefusalStopDetailsResumption> resumption`

          Whether another model can take over the turn with a token. `null` when the request does not enable `resumption`. When it is set, `fallback_credit_token` and `fallback_has_prefill_claim` are `null`.

          - `class BetaResumptionAvailableOnOtherModel`

            This refusal has a token for another model.

            - `JsonValue type = "available_on_other_model"`

            - `String token`

              Opaque token that lets another model take over the turn. Send the request again with `model` set to a permitted fallback target of the model that refused, without `fallbacks`, and with `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token. To continue the turn, end `messages` in all of the complete blocks of the turn. To start again, send none of them. The token expires 5 minutes after the refusal.

          - `class BetaResumptionUnavailable`

            This stop has no token.

            - `JsonValue type = "unavailable"`

      - `class BetaPauseStopDetails`

        The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.

        - `JsonValue type = "pause_turn"`

        - `BetaStopDetailsResumption resumption`

          Whether this stop has a token.

          - `class BetaResumptionAvailable`

            This stop has a token.

            - `JsonValue type = "available"`

            - `String token`

              Opaque token that continues the turn. Send the request again with the response's content at the end of `messages` in an `assistant` message, and `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token.

              Store the token and send it back unchanged, within 24 hours. It can be far larger than the rest of the response, and its size and encoding can change.

          - `class BetaResumptionUnavailable`

            This stop has no token.

      - `class BetaMaxTokensStopDetails`

        The response reached `max_tokens`.

        - `JsonValue type = "max_tokens"`

        - `BetaStopDetailsResumption resumption`

          Whether this stop has a token.

      - `class BetaServerTimeoutStopDetails`

        The response reached the server timeout.

        - `JsonValue type = "server_timeout"`

        - `BetaStopDetailsResumption resumption`

          Whether this stop has a token.

      - `class BetaEndTurnStopDetails`

        The model reached a natural stopping point.

        - `JsonValue type = "end_turn"`

      - `class BetaToolUseStopDetails`

        The model called one or more tools.

        - `JsonValue type = "tool_use"`

      - `class BetaStopSequenceStopDetails`

        The model wrote a stop sequence.

        - `JsonValue type = "stop_sequence"`

      - `class BetaCompactionStopDetails`

        The server compacted the conversation.

        - `JsonValue type = "compaction"`

      - `class BetaModelContextWindowExceededStopDetails`

        The turn filled the model's context window.

        - `JsonValue type = "model_context_window_exceeded"`

      - `class BetaSchemaEnforcementFailedStopDetails`

        The model's output didn't match your schema.

        - `JsonValue type = "schema_enforcement_failed"`

    - `Optional<BetaStopReason> stopReason`

      The reason the response stopped.

      Possible values:

      * `"end_turn"`: The model reached a natural stopping point.
      * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
      * `"stop_sequence"`: The model generated one of your `stop_sequences`.
      * `"tool_use"`: The model called one or more tools.
      * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
      * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
      * `"model_context_window_exceeded"`: The model reached its context window limit.
      * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

      This value is null only in the `message_start` event of a streaming response.

      - `END_TURN("end_turn")`

      - `MAX_TOKENS("max_tokens")`

      - `STOP_SEQUENCE("stop_sequence")`

      - `TOOL_USE("tool_use")`

      - `PAUSE_TURN("pause_turn")`

      - `SERVER_TIMEOUT("server_timeout")`

      - `COMPACTION("compaction")`

      - `REFUSAL("refusal")`

      - `MODEL_CONTEXT_WINDOW_EXCEEDED("model_context_window_exceeded")`

      - `SCHEMA_ENFORCEMENT_FAILED("schema_enforcement_failed")`

    - `Optional<String> stopSequence`

      Which custom stop sequence was generated, if any.

      This value will be a non-null string if one of your custom stop sequences was generated.

    - `BetaUsage usage`

      Billing and rate-limit usage.

      Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

      Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

      For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

      Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

      - `Optional<BetaCacheCreation> cacheCreation`

        Breakdown of cached tokens by TTL

        - `long ephemeral1hInputTokens`

          The number of input tokens used to create the 1 hour cache entry.

          minimum: 0

        - `long ephemeral5mInputTokens`

          The number of input tokens used to create the 5 minute cache entry.

          minimum: 0

      - `Optional<Long> cacheCreationInputTokens`

        The number of input tokens used to create the cache entry.

        minimum: 0

      - `Optional<Long> cacheReadInputTokens`

        The number of input tokens read from the cache.

        minimum: 0

      - `Optional<BetaFallbackCreditUsage> fallbackCredit`

        Outcome of the `fallback_credit_token` presented on this request.

        Present on every response to a non-batch request that carried a
        `fallback_credit_token`, in either redemption mode; absent otherwise (batch
        items accept and ignore the token and carry no outcome object).

        - `Status status`

          Whether the fallback-credit reprice was applied to this response's billing.

          A union discriminated on `type`. `redeemed`: the retry is billed as if
          the conversation had been on the retry model all along — including when the
          resulting shift is zero because there was nothing to move. `not_applied`:
          no reprice was applied; the arm's `reason` says why.

          - `class BetaFallbackCreditRedeemed`

            The reprice was applied: the retry is billed as if the conversation
            had been on the retry model all along.

            - `JsonValue type = "redeemed"`

          - `class BetaFallbackCreditNotApplied`

            No reprice was applied; `reason` says why.

            - `JsonValue type = "not_applied"`

            - `Reason reason`

              Why the reprice was not applied.

              A closed enum; additions to the redemption-check vocabulary arrive as
              deliberate schema updates.

              - `BODY_MISMATCH("body_mismatch")`

              - `CONTINUATION_EXCLUDED("continuation_excluded")`

              - `CONTINUATION_ONLY("continuation_only")`

              - `EXPIRED("expired")`

              - `INVALID_TARGET_MODEL("invalid_target_model")`

              - `NOT_ENABLED("not_enabled")`

              - `REPRICE_UNAVAILABLE("reprice_unavailable")`

              - `TEMPORARILY_UNAVAILABLE("temporarily_unavailable")`

              - `VARIANT_FIELDS_PRESENT("variant_fields_present")`

              - `WRONG_ORGANIZATION("wrong_organization")`

              - `WRONG_PLATFORM("wrong_platform")`

              - `WRONG_WORKSPACE("wrong_workspace")`

            - `Optional<List<String>> removeToRedeem`

              Request fields to remove before retrying, so the retry can redeem this
              token.

              Present exactly when `reason` is `variant_fields_present` — never null,
              never an empty array; absent otherwise. Fields are named only from your own request, and only after
              the sealed variant hash matched. A served best-effort retry has already
              been billed at normal price; nothing redeems retroactively, but a corrected
              re-send inside the token's five-minute window can still redeem.

      - `Optional<String> inferenceGeo`

        The geographic region where inference was performed for this request.

      - `long inputTokens`

        The number of input tokens which were used.

        minimum: 0

      - `Optional<List<Iteration>> iterations`

        Per-iteration token usage breakdown.

        Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

        - Calculate the context window size from the last `message` entry
        - Understand token accumulation across server-side tool use loops

        A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

        - `class BetaMessageIterationUsage`

          Token usage for a sampling iteration.

          - `JsonValue type = "message"`

            Usage for a sampling iteration

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

          - `long cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `long cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `Optional<Model> model`

            The model that will complete your prompt.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

        - `class BetaCompactionIterationUsage`

          Token usage for a compaction iteration.

          - `JsonValue type = "compaction"`

            Usage for a compaction iteration

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

          - `long cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `long cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

        - `class BetaAdvisorMessageIterationUsage`

          Token usage for an advisor sub-inference iteration.

          - `JsonValue type = "advisor_message"`

            Usage for an advisor sub-inference iteration

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

          - `long cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `long cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `Model model`

            The model that will complete your prompt.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

        - `class BetaFallbackMessageIterationUsage`

          Token usage for the fallback-model attempt of a server-side fallback request.

          The terminal entry of a fallback-served turn: when a fallback hop's
          output is the returned message, the entry for the iteration that
          completed it carries this type in place of `message`. A declined hop
          and the serving hop's earlier tool-loop iterations produce `message`
          entries. Whether a fallback model served the response is signalled by
          the presence of this entry in `usage.iterations`.

          - `JsonValue type = "fallback_message"`

            Usage for the fallback-model attempt that served the response

          - `Optional<BetaCacheCreation> cacheCreation`

            Breakdown of cached tokens by TTL

          - `long cacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `long cacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `long inputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `Model model`

            The model that will complete your prompt.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `long outputTokens`

            The number of output tokens which were used.

            minimum: 0

      - `long outputTokens`

        The number of output tokens which were used.

        minimum: 0

      - `Optional<BetaOutputTokensDetails> outputTokensDetails`

        Breakdown of output tokens by category.

        `output_tokens` remains the inclusive, authoritative total used for billing.
        This object provides a read-only decomposition for observability — for example,
        how many of the billed output tokens were spent on internal reasoning that may
        have been summarized before being returned to you.

        - `long thinkingTokens`

          Number of output tokens the model generated as internal reasoning, including
          the thinking-block delimiter tokens.

          Reflects the raw reasoning the model produced, not the (possibly shorter)
          summarized thinking text returned in the response body. It may differ from the model's exact
          generation count by a small number of tokens. Always ≤ `output_tokens`;
          `output_tokens - thinking_tokens` approximates the non-reasoning output.

          minimum: 0

      - `Optional<BetaServerToolUsage> serverToolUse`

        The number of server tool requests.

        - `long webFetchRequests`

          The number of web fetch tool requests.

          minimum: 0

        - `long webSearchRequests`

          The number of web search tool requests.

          minimum: 0

      - `Optional<ServiceTier> serviceTier`

        If the request used the priority, standard, or batch tier.

        - `STANDARD("standard")`

        - `PRIORITY("priority")`

        - `BATCH("batch")`

      - `Optional<Speed> speed`

        The inference speed mode used for this request.

        - `STANDARD("standard")`

        - `FAST("fast")`

    - `Optional<List<BetaIncompleteContentBlock>> incompleteContent`

      The block that was left out of `content` because the response stopped before the block finished. `[]` when no block was left out or the block is not shown, and in `message_start`: a streaming client builds the list from the block that closes with `incomplete: true`. Do not send an item back in a request.

      - `class BetaIncompleteTextBlock`

        - `JsonValue type = "incomplete_text"`

        - `Optional<List<BetaTextCitation>> citations`

          - `class BetaCitationCharLocation`

          - `class BetaCitationPageLocation`

          - `class BetaCitationContentBlockLocation`

          - `class BetaCitationsWebSearchResultLocation`

          - `class BetaCitationSearchResultLocation`

        - `String text`

      - `class BetaIncompleteThinkingBlock`

        - `JsonValue type = "incomplete_thinking"`

        - `String thinking`

      - `class BetaIncompleteToolUseBlock`

        - `JsonValue type = "incomplete_tool_use"`

        - `String name`

        - `String partialJson`

          The input so far. It can be empty, and it can be invalid JSON.

        - `String toolUseId`

        - `Optional<String> toolsetName`

        - `Optional<BetaToolUseCaller> caller`

          Which party invoked the tool call: the model directly, or a server tool on its behalf.

          - `class BetaDirectCaller`

            Tool invocation directly from the model.

          - `class BetaServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class BetaServerToolCaller20260120`

      - `class BetaIncompleteServerToolUseBlock`

        - `JsonValue type = "incomplete_server_tool_use"`

        - `String name`

        - `String partialJson`

          The input so far. It can be empty, and it can be invalid JSON.

        - `String toolUseId`

        - `Optional<BetaToolUseCaller> caller`

          Which party invoked the tool call: the model directly, or a server tool on its behalf.

      - `class BetaIncompleteMcpToolUseBlock`

        - `JsonValue type = "incomplete_mcp_tool_use"`

        - `String name`

        - `String partialJson`

          The input so far. It can be empty, and it can be invalid JSON.

        - `String serverName`

        - `String toolUseId`

    - `Optional<List<BetaInputTransformation>> inputTransformations`

      Changes the API made to the request's input before showing it to the model,
      and blocks that failed a binding check but were left unchanged: one entry per
      block, in request order. Two entry types today. `thinking_dropped` — a
      `thinking`, `redacted_thinking` or `connector_text` block from the request's
      `messages` that was removed from the prompt instead of being shown to the
      model because it failed a binding check. `thinking_mismatch_allowed` — a
      `thinking` or `redacted_thinking` block that failed the conversation check
      (the conversation before it differs from the one it was created in, or it
      carries no record of one on a model that requires it) and was shown to the
      model all the same, because that check is not enforced for this request.
      More entry types may be added over time; ignore types you do not recognize.

      Requires `anthropic-beta: thinking-binding-controls-2026-08-01`. Present on
      every such response from a model that supports extended thinking, as `[]`
      when there is no entry to report; without the beta, blocks are removed or
      left in place all the same but nothing is reported. Removed blocks contribute
      nothing to `usage.input_tokens`; blocks left in place count as sent. When
      streaming, the array is final in `message_start`; the final `message_delta`
      event carries it only when a server-side model fallback happened mid-stream,
      in which case it holds the serving model's entries and replaces the one in
      `message_start`.

      - `class BetaThinkingDroppedInputTransformation`

        - `JsonValue type = "thinking_dropped"`

          Always `thinking_dropped` for this entry type.

        - `String path`

          Where the removed block was in your request, as `messages.{i}.content.{j}`:
          `i` indexes the `messages` array you sent and `j` that message's `content`
          array — the same form error messages use.

        - `Reason reason`

          Which binding check removed the block: `model_binding_mismatch` — it was
          created by a model whose reasoning the requested model may not read;
          `prefix_binding_mismatch` — the conversation before it differs from the
          conversation it was created in (the rest of that turn's consecutive thinking
          blocks are removed with it, each with this reason);
          `organization_binding_mismatch` — it was created under a different
          organization (an Anthropic organization, AWS account or Google Cloud project)
          and this organization is not one of its additional organizations;
          `end_user_binding_mismatch` — it was created for a different end user, or
          was removed by the consumer-organization binding. A block that would fail
          several checks reports one reason, in this order of precedence:
          `organization_binding_mismatch`, `end_user_binding_mismatch`,
          `model_binding_mismatch`, `prefix_binding_mismatch`.

          - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

          - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

          - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

          - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`

      - `class BetaThinkingMismatchAllowedInputTransformation`

        - `JsonValue type = "thinking_mismatch_allowed"`

          Always `thinking_mismatch_allowed` for this entry type.

        - `String path`

          Where the block is in your request, as `messages.{i}.content.{j}`:
          `i` indexes the `messages` array you sent and `j` that message's `content`
          array — the same form error messages use.

        - `Reason reason`

          Which binding check the block failed; the block was shown to the model all
          the same. Always `prefix_binding_mismatch` today — the conversation before
          the block differs from the conversation it was created in, or the block
          carries no record of one on a model that requires it. Were the check
          enforced for this request, the block would have been removed or the request
          rejected (`thinking.block_binding.prefix_mismatch_behavior`). A removal also
          takes the rest of that turn's consecutive thinking blocks, whereas here each
          block is checked on its own, so `thinking_mismatch_allowed` entries are a
          lower bound on what enforcement would remove.

          - `MODEL_BINDING_MISMATCH("model_binding_mismatch")`

          - `PREFIX_BINDING_MISMATCH("prefix_binding_mismatch")`

          - `ORGANIZATION_BINDING_MISMATCH("organization_binding_mismatch")`

          - `END_USER_BINDING_MISMATCH("end_user_binding_mismatch")`
