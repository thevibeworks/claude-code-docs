---
title: Create a Message
url: https://platform.claude.com/docs/en/api/go/beta/messages/create
---

# Create a Message

`client.Beta.Messages.New(ctx, params) (*BetaMessage, error)`

**POST** `/v1/messages`

Send a structured list of input messages with text and/or image content, and the model will generate the next message in the conversation.

The Messages API can be used for either single queries or stateless multi-turn conversations.

Learn more about the Messages API in our [user guide](https://platform.claude.com/docs/en/get-started?sdk_languages=go)

## Parameters

- `params BetaMessageNewParams`

  - `MaxTokens int64`

    The maximum number of tokens to generate before stopping.

    Note that our models may stop _before_ reaching this maximum. The limit applies to each call to the requested model. A request that uses server tools can call the model more than once, so `usage.output_tokens` can exceed `max_tokens`.

    Set to `0` to populate the [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=go#pre-warming-the-cache) without generating a response.

    Different models have different maximum values for this parameter.  See [models](https://platform.claude.com/docs/en/about-claude/models/overview?sdk_languages=go) for details.

    minimum: 0

  - `Messages []BetaMessageParam`

    Input messages.

    Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

    Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

    If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=go#prefill-not-supported).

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

    See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=go).

    Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=go#give-claude-a-role), you can use the top-level `system` parameter.

    There is a limit of 100,000 messages in a single request.

    - `type BetaUserMessageParam`

      - `Content []BetaContentBlockParamUnion`

        - `[]BetaContentBlockParamUnion`

          - `type BetaTextBlockParam`

            - `Type Text`

            - `Text string`

              minLength: 1

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

              - `Type Ephemeral`

              - `TTL BetaCacheControlEphemeralTTL Optional`

                The time-to-live for the cache control breakpoint.

                This may be one the following values:

                - `5m`: 5 minutes
                - `1h`: 1 hour

                Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=go) for details.

                - `const BetaCacheControlEphemeralTTLTTL5m BetaCacheControlEphemeralTTL = "5m"`

                - `const BetaCacheControlEphemeralTTLTTL1h BetaCacheControlEphemeralTTL = "1h"`

            - `Citations []BetaTextCitationParamUnion Optional`

              - `type BetaCitationCharLocationParam`

                - `Type CharLocation`

                - `CitedText string`

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndCharIndex int64`

                - `StartCharIndex int64`

                  minimum: 0

              - `type BetaCitationPageLocationParam`

                - `Type PageLocation`

                - `CitedText string`

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndPageNumber int64`

                - `StartPageNumber int64`

                  minimum: 1

              - `type BetaCitationContentBlockLocationParam`

                - `Type ContentBlockLocation`

                - `CitedText string`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndBlockIndex int64`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `StartBlockIndex int64`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `type BetaCitationWebSearchResultLocationParam`

                - `Type WebSearchResultLocation`

                - `CitedText string`

                - `EncryptedIndex string`

                - `Title string`

                  minLength: 1, maxLength: 512

                - `URL string`

                  minLength: 1

              - `type BetaCitationSearchResultLocationParam`

                - `Type SearchResultLocation`

                - `CitedText string`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `EndBlockIndex int64`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `SearchResultIndex int64`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `Source string`

                - `StartBlockIndex int64`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `Title string`

          - `type BetaImageBlockParam`

            - `Type Image`

            - `Source BetaImageBlockParamSourceUnion`

              - `type BetaBase64ImageSource`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType BetaBase64ImageSourceMediaType`

                  - `const BetaBase64ImageSourceMediaTypeImageJPEG BetaBase64ImageSourceMediaType = "image/jpeg"`

                  - `const BetaBase64ImageSourceMediaTypeImagePNG BetaBase64ImageSourceMediaType = "image/png"`

                  - `const BetaBase64ImageSourceMediaTypeImageGIF BetaBase64ImageSourceMediaType = "image/gif"`

                  - `const BetaBase64ImageSourceMediaTypeImageWebP BetaBase64ImageSourceMediaType = "image/webp"`

              - `type BetaURLImageSourceParam`

                - `Type URL`

                - `URL string`

              - `type BetaFileImageSourceParam`

                - `Type File`

                - `FileID string`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Transformations BetaImageTransformationsParam Optional`

              Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

              - `OversizedImage BetaImageTransformationsParamOversizedImage Optional`

                What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

                - `const BetaImageTransformationsParamOversizedImageDownsize BetaImageTransformationsParamOversizedImage = "downsize"`

                - `const BetaImageTransformationsParamOversizedImageError BetaImageTransformationsParamOversizedImage = "error"`

          - `type BetaRequestDocumentBlockParam`

            - `Type Document`

            - `Source BetaRequestDocumentBlockSourceUnionParam`

              - `type BetaBase64PDFSource`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType ApplicationPDF`

              - `type BetaPlainTextSource`

                - `Type Text`

                - `Data string`

                - `MediaType TextPlain`

              - `type BetaContentBlockSourceParam`

                - `Type Content`

                - `Content BetaContentBlockSourceContentUnionParam`

                  - `string`

                  - `[]BetaContentBlockSourceContentUnionParam`

                    - `type BetaTextBlockParam`

                    - `type BetaImageBlockParam`

              - `type BetaURLPDFSourceParam`

                - `Type URL`

                - `URL string`

              - `type BetaFileDocumentSourceParam`

                - `Type File`

                - `FileID string`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Citations BetaCitationsConfigParam Optional`

              - `Enabled bool Optional`

            - `Context string Optional`

              minLength: 1

            - `Title string Optional`

              minLength: 1, maxLength: 500

          - `type BetaSearchResultBlockParam`

            - `Type SearchResult`

            - `Content []BetaTextBlockParam`

              - `Type Text`

              - `Text string`

                minLength: 1

              - `CacheControl BetaCacheControlEphemeralParam Optional`

                Create a cache control breakpoint at this content block.

              - `Citations []BetaTextCitationParamUnion Optional`

            - `Source string`

            - `Title string`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Citations BetaCitationsConfigParam Optional`

          - `type BetaThinkingBlockParam`

            - `Type Thinking`

            - `Signature string`

              The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

              Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

            - `Thinking string`

              The `thinking` text of this block as returned by the API.

          - `type BetaRedactedThinkingBlockParam`

            - `Type RedactedThinking`

            - `Data string`

              The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

          - `type BetaToolUseBlockParam`

            - `Type ToolUse`

            - `ID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input map[string]any`

            - `Name string`

              minLength: 1, maxLength: 200

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller BetaToolUseBlockParamCallerUnion Optional`

              - `type BetaDirectCaller`

                Tool invocation directly from the model.

                - `Type Direct`

              - `type BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `Type CodeExecution20250825`

                - `ToolID string`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `type BetaServerToolCaller20260120`

                - `Type CodeExecution20260120`

                - `ToolID string`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `ToolsetName string Optional`

              For a toolset member tool_use, the toolset family this member belongs to.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `type BetaToolResultBlockParam`

            - `Type ToolResult`

            - `ToolUseID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Content []BetaToolResultBlockParamContentUnion Optional`

              - `[]BetaToolResultBlockParamContentUnion`

                - `type BetaTextBlockParam`

                - `type BetaImageBlockParam`

                - `type BetaSearchResultBlockParam`

                - `type BetaRequestDocumentBlockParam`

                - `type BetaToolReferenceBlockParam`

                  Tool reference block that can be included in tool_result content.

                  - `Type ToolReference`

                  - `ToolName string`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `CacheControl BetaCacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

                - `type BetaBrowserStateBlockParam`

                  The caller's browser state after a browser toolset member call —
                  the full inventory of open tabs, which tab is active, and any side
                  effects (tabs opened, download state changes) the call produced.

                  At most one per `tool_result`, only on a non-error result answering a
                  browser toolset member `tool_use`. The server renders the
                  model-visible text from it; the model never sees the raw fields.

                  - `Type BrowserState`

                  - `Tabs []BetaBrowserStateTabEntryParam`

                    All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                    maxItems: 100

                    - `TabID string`

                      The caller-assigned identifier for this tab, unique within the inventory.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `Title string`

                      The title of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `URL string`

                      The URL of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `Active bool Optional`

                      Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                  - `CacheControl BetaCacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

                  - `StateChanges []BetaBrowserStateChangeUnionParam Optional`

                    Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                    minItems: 1, maxItems: 200

                    - `type BetaBrowserStateChangeTabOpenedParam`

                      A tab this call's execution opened that remains open at its end —
                      the creation delta of the `tabs` inventory, not an event log.

                      Carries only the `tab_id`; the tab's `title` and `url` live on its
                      `tabs` entry, which must include the same `tab_id`. A tab opened
                      during a failed call gets no deferred `tab_opened`; it simply appears
                      in the next result's `tabs` inventory.

                      - `Type TabOpened`

                      - `TabID string`

                        The `tab_id` of the opened tab, present in `tabs`.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `type BetaBrowserStateChangeDownloadStartedParam`

                      A file download that started during this call.

                      - `Type DownloadStarted`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `type BetaBrowserStateChangeDownloadCompletedParam`

                      A file download that finished during this call, reported with the
                      same `download_id` as its `download_started` — or without a prior
                      `download_started`, when the download finished during the call that
                      started it (at most one state change per `download_id` per result).

                      - `Type DownloadCompleted`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Path string Optional`

                        Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `SizeBytes int64 Optional`

                        The completed download's size.

                        minimum: 0

                    - `type BetaBrowserStateChangeDownloadFailedParam`

                      A file download that failed — or was cancelled — during this call.

                      - `Type DownloadFailed`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Error string Optional`

                        The failure or cancellation detail, when known.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

            - `IsError bool Optional`

            - `Status BetaToolResultBlockParamStatus Optional`

              The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

              - `const BetaToolResultBlockParamStatusRunning BetaToolResultBlockParamStatus = "running"`

              - `const BetaToolResultBlockParamStatusCompleted BetaToolResultBlockParamStatus = "completed"`

              - `const BetaToolResultBlockParamStatusFailed BetaToolResultBlockParamStatus = "failed"`

            - `ToolsetName string Optional`

              For a toolset member tool_result, the toolset family of the paired tool_use.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `type BetaServerToolUseBlockParam`

            - `Type ServerToolUse`

            - `ID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Input map[string]any`

            - `Name BetaServerToolUseBlockParamName`

              - `const BetaServerToolUseBlockParamNameAdvisor BetaServerToolUseBlockParamName = "advisor"`

              - `const BetaServerToolUseBlockParamNameWebSearch BetaServerToolUseBlockParamName = "web_search"`

              - `const BetaServerToolUseBlockParamNameWebFetch BetaServerToolUseBlockParamName = "web_fetch"`

              - `const BetaServerToolUseBlockParamNameCodeExecution BetaServerToolUseBlockParamName = "code_execution"`

              - `const BetaServerToolUseBlockParamNameBashCodeExecution BetaServerToolUseBlockParamName = "bash_code_execution"`

              - `const BetaServerToolUseBlockParamNameTextEditorCodeExecution BetaServerToolUseBlockParamName = "text_editor_code_execution"`

              - `const BetaServerToolUseBlockParamNameToolSearchToolRegex BetaServerToolUseBlockParamName = "tool_search_tool_regex"`

              - `const BetaServerToolUseBlockParamNameToolSearchToolBm25 BetaServerToolUseBlockParamName = "tool_search_tool_bm25"`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller BetaServerToolUseBlockParamCallerUnion Optional`

              - `type BetaDirectCaller`

                Tool invocation directly from the model.

              - `type BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type BetaServerToolCaller20260120`

          - `type BetaWebSearchToolResultBlockParam`

            - `Type WebSearchToolResult`

            - `Content BetaWebSearchToolResultBlockParamContentUnion`

              - `[]BetaWebSearchResultBlockParam`

                - `Type WebSearchResult`

                - `EncryptedContent string`

                - `Title string`

                - `URL string`

                - `PageAge string Optional`

              - `type BetaWebSearchToolRequestErrorObjectParam`

                - `Type WebSearchToolResultError`

                - `ErrorCode BetaWebSearchToolResultErrorCode`

                  - `const BetaWebSearchToolResultErrorCodeInvalidToolInput BetaWebSearchToolResultErrorCode = "invalid_tool_input"`

                  - `const BetaWebSearchToolResultErrorCodeUnavailable BetaWebSearchToolResultErrorCode = "unavailable"`

                  - `const BetaWebSearchToolResultErrorCodeMaxUsesExceeded BetaWebSearchToolResultErrorCode = "max_uses_exceeded"`

                  - `const BetaWebSearchToolResultErrorCodeTooManyRequests BetaWebSearchToolResultErrorCode = "too_many_requests"`

                  - `const BetaWebSearchToolResultErrorCodeQueryTooLong BetaWebSearchToolResultErrorCode = "query_too_long"`

                  - `const BetaWebSearchToolResultErrorCodeRequestTooLarge BetaWebSearchToolResultErrorCode = "request_too_large"`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller BetaWebSearchToolResultBlockParamCallerUnion Optional`

              - `type BetaDirectCaller`

                Tool invocation directly from the model.

              - `type BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type BetaServerToolCaller20260120`

          - `type BetaWebFetchToolResultBlockParam`

            - `Type WebFetchToolResult`

            - `Content BetaWebFetchToolResultBlockParamContentUnion`

              - `type BetaWebFetchToolResultErrorBlockParam`

                - `Type WebFetchToolResultError`

                - `ErrorCode BetaWebFetchToolResultErrorCode`

                  - `const BetaWebFetchToolResultErrorCodeInvalidToolInput BetaWebFetchToolResultErrorCode = "invalid_tool_input"`

                  - `const BetaWebFetchToolResultErrorCodeURLTooLong BetaWebFetchToolResultErrorCode = "url_too_long"`

                  - `const BetaWebFetchToolResultErrorCodeURLNotAllowed BetaWebFetchToolResultErrorCode = "url_not_allowed"`

                  - `const BetaWebFetchToolResultErrorCodeURLNotInPriorContext BetaWebFetchToolResultErrorCode = "url_not_in_prior_context"`

                  - `const BetaWebFetchToolResultErrorCodeURLNotAccessible BetaWebFetchToolResultErrorCode = "url_not_accessible"`

                  - `const BetaWebFetchToolResultErrorCodeUnsupportedContentType BetaWebFetchToolResultErrorCode = "unsupported_content_type"`

                  - `const BetaWebFetchToolResultErrorCodeTooManyRequests BetaWebFetchToolResultErrorCode = "too_many_requests"`

                  - `const BetaWebFetchToolResultErrorCodeMaxUsesExceeded BetaWebFetchToolResultErrorCode = "max_uses_exceeded"`

                  - `const BetaWebFetchToolResultErrorCodeUnavailable BetaWebFetchToolResultErrorCode = "unavailable"`

                  - `const BetaWebFetchToolResultErrorCodeContentTooLarge BetaWebFetchToolResultErrorCode = "content_too_large"`

              - `type BetaWebFetchBlockParam`

                - `Type WebFetchResult`

                - `Content BetaRequestDocumentBlockParam`

                - `URL string`

                  Fetched content URL

                - `RetrievedAt string Optional`

                  ISO 8601 timestamp when the content was retrieved

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller BetaWebFetchToolResultBlockParamCallerUnion Optional`

              - `type BetaDirectCaller`

                Tool invocation directly from the model.

              - `type BetaServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type BetaServerToolCaller20260120`

          - `type BetaAdvisorToolResultBlockParam`

            - `Type AdvisorToolResult`

            - `Content BetaAdvisorToolResultBlockParamContentUnion`

              - `type BetaAdvisorToolResultErrorParam`

                - `Type AdvisorToolResultError`

                - `ErrorCode BetaAdvisorToolResultErrorParamErrorCode`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeMaxUsesExceeded BetaAdvisorToolResultErrorParamErrorCode = "max_uses_exceeded"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodePromptTooLong BetaAdvisorToolResultErrorParamErrorCode = "prompt_too_long"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeTooManyRequests BetaAdvisorToolResultErrorParamErrorCode = "too_many_requests"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeOverloaded BetaAdvisorToolResultErrorParamErrorCode = "overloaded"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeUnavailable BetaAdvisorToolResultErrorParamErrorCode = "unavailable"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeExecutionTimeExceeded BetaAdvisorToolResultErrorParamErrorCode = "execution_time_exceeded"`

                  - `const BetaAdvisorToolResultErrorParamErrorCodeModelNotFound BetaAdvisorToolResultErrorParamErrorCode = "model_not_found"`

              - `type BetaAdvisorResultBlockParam`

                - `Type AdvisorResult`

                - `Text string`

                - `StopReason string Optional`

              - `type BetaAdvisorRedactedResultBlockParam`

                - `Type AdvisorRedactedResult`

                - `EncryptedContent string`

                  Opaque blob produced by a prior response; must be round-tripped verbatim.

                - `StopReason string Optional`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaCodeExecutionToolResultBlockParam`

            - `Type CodeExecutionToolResult`

            - `Content BetaCodeExecutionToolResultBlockParamContentUnion`

              - `type BetaCodeExecutionToolResultErrorParam`

                - `Type CodeExecutionToolResultError`

                - `ErrorCode BetaCodeExecutionToolResultErrorCode`

                  - `const BetaCodeExecutionToolResultErrorCodeInvalidToolInput BetaCodeExecutionToolResultErrorCode = "invalid_tool_input"`

                  - `const BetaCodeExecutionToolResultErrorCodeUnavailable BetaCodeExecutionToolResultErrorCode = "unavailable"`

                  - `const BetaCodeExecutionToolResultErrorCodeTooManyRequests BetaCodeExecutionToolResultErrorCode = "too_many_requests"`

                  - `const BetaCodeExecutionToolResultErrorCodeExecutionTimeExceeded BetaCodeExecutionToolResultErrorCode = "execution_time_exceeded"`

              - `type BetaCodeExecutionResultBlockParam`

                - `Type CodeExecutionResult`

                - `Content []BetaCodeExecutionOutputBlockParam`

                  - `Type CodeExecutionOutput`

                  - `FileID string`

                - `ReturnCode int64`

                - `Stderr string`

                - `Stdout string`

              - `type BetaEncryptedCodeExecutionResultBlockParam`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

                - `Type EncryptedCodeExecutionResult`

                - `Content []BetaCodeExecutionOutputBlockParam`

                  - `Type CodeExecutionOutput`

                  - `FileID string`

                - `EncryptedStdout string`

                - `ReturnCode int64`

                - `Stderr string`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaBashCodeExecutionToolResultBlockParam`

            - `Type BashCodeExecutionToolResult`

            - `Content BetaBashCodeExecutionToolResultBlockParamContentUnion`

              - `type BetaBashCodeExecutionToolResultErrorParam`

                - `Type BashCodeExecutionToolResultError`

                - `ErrorCode BetaBashCodeExecutionToolResultErrorParamErrorCode`

                  - `const BetaBashCodeExecutionToolResultErrorParamErrorCodeInvalidToolInput BetaBashCodeExecutionToolResultErrorParamErrorCode = "invalid_tool_input"`

                  - `const BetaBashCodeExecutionToolResultErrorParamErrorCodeUnavailable BetaBashCodeExecutionToolResultErrorParamErrorCode = "unavailable"`

                  - `const BetaBashCodeExecutionToolResultErrorParamErrorCodeTooManyRequests BetaBashCodeExecutionToolResultErrorParamErrorCode = "too_many_requests"`

                  - `const BetaBashCodeExecutionToolResultErrorParamErrorCodeExecutionTimeExceeded BetaBashCodeExecutionToolResultErrorParamErrorCode = "execution_time_exceeded"`

                  - `const BetaBashCodeExecutionToolResultErrorParamErrorCodeOutputFileTooLarge BetaBashCodeExecutionToolResultErrorParamErrorCode = "output_file_too_large"`

              - `type BetaBashCodeExecutionResultBlockParam`

                - `Type BashCodeExecutionResult`

                - `Content []BetaBashCodeExecutionOutputBlockParam`

                  - `Type BashCodeExecutionOutput`

                  - `FileID string`

                - `ReturnCode int64`

                - `Stderr string`

                - `Stdout string`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaTextEditorCodeExecutionToolResultBlockParam`

            - `Type TextEditorCodeExecutionToolResult`

            - `Content BetaTextEditorCodeExecutionToolResultBlockParamContentUnion`

              - `type BetaTextEditorCodeExecutionToolResultErrorParam`

                - `Type TextEditorCodeExecutionToolResultError`

                - `ErrorCode BetaTextEditorCodeExecutionToolResultErrorParamErrorCode`

                  - `const BetaTextEditorCodeExecutionToolResultErrorParamErrorCodeInvalidToolInput BetaTextEditorCodeExecutionToolResultErrorParamErrorCode = "invalid_tool_input"`

                  - `const BetaTextEditorCodeExecutionToolResultErrorParamErrorCodeUnavailable BetaTextEditorCodeExecutionToolResultErrorParamErrorCode = "unavailable"`

                  - `const BetaTextEditorCodeExecutionToolResultErrorParamErrorCodeTooManyRequests BetaTextEditorCodeExecutionToolResultErrorParamErrorCode = "too_many_requests"`

                  - `const BetaTextEditorCodeExecutionToolResultErrorParamErrorCodeExecutionTimeExceeded BetaTextEditorCodeExecutionToolResultErrorParamErrorCode = "execution_time_exceeded"`

                  - `const BetaTextEditorCodeExecutionToolResultErrorParamErrorCodeFileNotFound BetaTextEditorCodeExecutionToolResultErrorParamErrorCode = "file_not_found"`

                - `ErrorMessage string Optional`

              - `type BetaTextEditorCodeExecutionViewResultBlockParam`

                - `Type TextEditorCodeExecutionViewResult`

                - `Content string`

                - `FileType BetaTextEditorCodeExecutionViewResultBlockParamFileType`

                  - `const BetaTextEditorCodeExecutionViewResultBlockParamFileTypeText BetaTextEditorCodeExecutionViewResultBlockParamFileType = "text"`

                  - `const BetaTextEditorCodeExecutionViewResultBlockParamFileTypeImage BetaTextEditorCodeExecutionViewResultBlockParamFileType = "image"`

                  - `const BetaTextEditorCodeExecutionViewResultBlockParamFileTypePDF BetaTextEditorCodeExecutionViewResultBlockParamFileType = "pdf"`

                - `NumLines int64 Optional`

                - `StartLine int64 Optional`

                - `TotalLines int64 Optional`

              - `type BetaTextEditorCodeExecutionCreateResultBlockParam`

                - `Type TextEditorCodeExecutionCreateResult`

                - `IsFileUpdate bool`

              - `type BetaTextEditorCodeExecutionStrReplaceResultBlockParam`

                - `Type TextEditorCodeExecutionStrReplaceResult`

                - `Lines []string Optional`

                - `NewLines int64 Optional`

                - `NewStart int64 Optional`

                - `OldLines int64 Optional`

                - `OldStart int64 Optional`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaToolSearchToolResultBlockParam`

            - `Type ToolSearchToolResult`

            - `Content BetaToolSearchToolResultBlockParamContentUnion`

              - `type BetaToolSearchToolResultErrorParam`

                - `Type ToolSearchToolResultError`

                - `ErrorCode BetaToolSearchToolResultErrorParamErrorCode`

                  - `const BetaToolSearchToolResultErrorParamErrorCodeInvalidToolInput BetaToolSearchToolResultErrorParamErrorCode = "invalid_tool_input"`

                  - `const BetaToolSearchToolResultErrorParamErrorCodeUnavailable BetaToolSearchToolResultErrorParamErrorCode = "unavailable"`

                  - `const BetaToolSearchToolResultErrorParamErrorCodeTooManyRequests BetaToolSearchToolResultErrorParamErrorCode = "too_many_requests"`

                  - `const BetaToolSearchToolResultErrorParamErrorCodeExecutionTimeExceeded BetaToolSearchToolResultErrorParamErrorCode = "execution_time_exceeded"`

                - `ErrorMessage string Optional`

              - `type BetaToolSearchToolSearchResultBlockParam`

                - `Type ToolSearchToolSearchResult`

                - `ToolReferences []BetaToolReferenceBlockParam`

                  - `Type ToolReference`

                  - `ToolName string`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `CacheControl BetaCacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaMCPToolUseBlockParam`

            - `Type MCPToolUse`

            - `ID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input map[string]any`

            - `Name string`

            - `ServerName string`

              The name of the MCP server

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaRequestMCPToolResultBlockParam`

            - `Type MCPToolResult`

            - `ToolUseID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Content BetaRequestMCPToolResultBlockParamContentUnion Optional`

              - `string`

              - `[]BetaMCPToolResultContentParamUnion`

                - `type BetaTextBlockParam`

                - `type BetaMCPToolResultImageBlockParam`

                  An image from an MCP tool's result, sent back from an earlier response.

                  - `Type Image`

                  - `Source BetaMCPToolResultImageBlockParamSourceUnion`

                    The image's media type and base64 data.

                    - `type BetaBase64ImageSource`

                  - `Transformations BetaImageTransformationsParam Optional`

                    Configures the transformations the server applies to this image before the model observes it.

            - `IsError bool Optional`

          - `type BetaContainerUploadBlockParam`

            A content block that represents a file to be uploaded to the container
            Files uploaded via this block will be available in the container's input directory.

            - `Type ContainerUpload`

            - `FileID string`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BetaCompactionBlockParam`

            A compaction block containing summary of previous context.

            Users should round-trip these blocks from responses to subsequent requests
            to maintain context across compaction boundaries.

            When content is None, the block represents a failed compaction. The server
            treats these as no-ops. Empty string content is not allowed.

            - `Type Compaction`

            - `CacheControl BetaCacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Content string Optional`

              Summary of previously compacted content, or null if compaction failed

            - `EncryptedContent string Optional`

              Opaque metadata from prior compaction, to be round-tripped verbatim

            - `Signature string Optional`

              The block's signature as returned, to be sent back verbatim

            - `ToolChanges []BetaCompactionBlockParamToolChangeUnion Optional`

              The tool changes of the compacted range, as the server returned them on this block: the `tool_addition` and `tool_removal` entries that take the request's `tools` to the tool set in effect at the end of the range. Send them back unchanged with the block.

              - `type BetaRequestToolAdditionBlockParam`

                Mid-conversation directive to make a tool available.

                `tool` is a reference to a tool (or MCP toolset) declared in the
                request's `tools`. Under the `inline-tools-2026-09-15` beta it may
                instead be a reference to a tool defined earlier in `messages`, or a
                `tool_definition` object that carries an inline tool definition in
                `definition` (the same object a `tools` entry holds). An `mcp_toolset`
                definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
                offered to the model from this point in the conversation onward.

                - `Type ToolAddition`

                - `Tool BetaRequestToolAdditionBlockToolUnionParam`

                  - `type BetaToolChangeToolReferenceParam`

                    Reference to a single tool, by the name the model uses to call it: a
                    tool declared in `tools` or defined by an earlier `tool_addition`
                    block. Does not accept the composed `{server}_{name}` form the server
                    assigns to MCP-resolved tools; use `mcp_tool_reference` or
                    `mcp_toolset_reference` for those.

                    - `Type ToolReference`

                    - `Name string`

                      pattern: ^[a-zA-Z0-9_-]{1,128}$

                  - `type BetaToolChangeMCPToolReferenceParam`

                    Reference to a single MCP tool by its server and remote name; the
                    same `server_name`/`name` pair `mcp_tool_use` carries.

                    - `Type MCPToolReference`

                    - `Name string`

                    - `ServerName string`

                  - `type BetaToolChangeMCPToolsetReferenceParam`

                    Reference to every tool in the named MCP server's toolset.

                    - `Type MCPToolsetReference`

                    - `ServerName string`

                  - `type BetaToolChangeToolDefinitionParam`

                    A tool defined by value: `definition` is a `tools` entry (any kind
                    `tools` accepts, an MCP toolset included). An `mcp_toolset` given here
                    also requires `mcp-client-2026-09-15` or a later MCP beta.

                    - `Type ToolDefinition`

                    - `Definition BetaToolUnionParam`

                      - `type BetaToolParam`

                        - `Type BetaToolType Optional`

                        - `InputSchema BetaToolInputSchemaParam`

                          [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                          This defines the shape of the `input` that your tool accepts and that the model will produce.

                          - `Type Object`

                          - `Properties map[string]any Optional`

                          - `Required []string Optional`

                        - `Name string`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                          minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeralParam Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Description string Optional`

                          Description of what this tool does.

                          Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                        - `EagerInputStreaming bool Optional`

                          Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolBash20241022`

                        - `Type Bash20241022`

                        - `Name Bash`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolBash20250124`

                        - `Type Bash20250124`

                        - `Name Bash`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaCodeExecutionTool20250522`

                        - `Type CodeExecution20250522`

                        - `Name CodeExecution`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaCodeExecutionTool20250825`

                        - `Type CodeExecution20250825`

                        - `Name CodeExecution`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaCodeExecutionTool20260120`

                        A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                        REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                        See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=go#tool-versions) to learn what each tool version adds.

                        - `Type CodeExecution20260120`

                        - `Name CodeExecution`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaCodeExecutionTool20260521`

                        Code execution tool with REPL state persistence.

                        - `Type CodeExecution20260521`

                        - `Name CodeExecution`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaBrowserToolset20260801`

                        The browser toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the browser tool family. The model is served
                        the family's tool with any members disabled via `configs` removed
                        from its schema.

                        - `Type BrowserToolset20260801`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Configs BetaBrowserToolsetConfigs Optional`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Type BetaBrowserTypeConfig Optional`

                            `type`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `CloseTab BetaBrowserCloseTabConfig Optional`

                            `close_tab`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `DoubleClick BetaBrowserDoubleClickConfig Optional`

                            `double_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `FileUpload BetaBrowserFileUploadConfig Optional`

                            `file_upload`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Find BetaBrowserFindConfig Optional`

                            `find`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `FormInput BetaBrowserFormInputConfig Optional`

                            `form_input`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `GetPageText BetaBrowserGetPageTextConfig Optional`

                            `get_page_text`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `HoldKey BetaBrowserHoldKeyConfig Optional`

                            `hold_key`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Hover BetaBrowserHoverConfig Optional`

                            `hover`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `JavascriptExec BetaBrowserJavascriptExecConfig Optional`

                            `javascript_exec`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Key BetaBrowserKeyConfig Optional`

                            `key`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftClick BetaBrowserLeftClickConfig Optional`

                            `left_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftClickDrag BetaBrowserLeftClickDragConfig Optional`

                            `left_click_drag`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftMouseDown BetaBrowserLeftMouseDownConfig Optional`

                            `left_mouse_down`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftMouseUp BetaBrowserLeftMouseUpConfig Optional`

                            `left_mouse_up`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `ListTabs BetaBrowserListTabsConfig Optional`

                            `list_tabs`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `MiddleClick BetaBrowserMiddleClickConfig Optional`

                            `middle_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `MouseMove BetaBrowserMouseMoveConfig Optional`

                            `mouse_move`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Navigate BetaBrowserNavigateConfig Optional`

                            `navigate`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `NewTab BetaBrowserNewTabConfig Optional`

                            `new_tab`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `ReadConsole BetaBrowserReadConsoleConfig Optional`

                            `read_console`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `ReadNetwork BetaBrowserReadNetworkConfig Optional`

                            `read_network`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `ReadPage BetaBrowserReadPageConfig Optional`

                            `read_page`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `RightClick BetaBrowserRightClickConfig Optional`

                            `right_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Screenshot BetaBrowserScreenshotConfig Optional`

                            `screenshot`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Scroll BetaBrowserScrollConfig Optional`

                            `scroll`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `ScrollTo BetaBrowserScrollToConfig Optional`

                            `scroll_to`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `SwitchTab BetaBrowserSwitchTabConfig Optional`

                            `switch_tab`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `TripleClick BetaBrowserTripleClickConfig Optional`

                            `triple_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Wait BetaBrowserWaitConfig Optional`

                            `wait`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Zoom BetaBrowserZoomConfig Optional`

                            `zoom`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `type BetaToolComputerUse20241022`

                        - `Type Computer20241022`

                        - `DisplayHeightPx int64`

                          The height of the display in pixels.

                          minimum: 1

                        - `DisplayWidthPx int64`

                          The width of the display in pixels.

                          minimum: 1

                        - `Name Computer`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `DisplayNumber int64 Optional`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaMemoryTool20250818`

                        - `Type Memory20250818`

                        - `Name Memory`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolComputerUse20250124`

                        - `Type Computer20250124`

                        - `DisplayHeightPx int64`

                          The height of the display in pixels.

                          minimum: 1

                        - `DisplayWidthPx int64`

                          The width of the display in pixels.

                          minimum: 1

                        - `Name Computer`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `DisplayNumber int64 Optional`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolTextEditor20241022`

                        - `Type TextEditor20241022`

                        - `Name StrReplaceEditor`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolComputerUse20251124`

                        - `Type Computer20251124`

                        - `DisplayHeightPx int64`

                          The height of the display in pixels.

                          minimum: 1

                        - `DisplayWidthPx int64`

                          The width of the display in pixels.

                          minimum: 1

                        - `Name Computer`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `DisplayNumber int64 Optional`

                          The X11 display number (e.g. 0, 1) for the display.

                          minimum: 0

                        - `EnableZoom bool Optional`

                          Whether to enable an action to take a zoomed-in screenshot of the screen.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaComputerToolset20260801`

                        The computer toolset: a single `tools[]` entry (carrying no
                        `name`) that declares the computer tool family. The model is
                        served the family's tool with any members disabled via `configs`
                        removed from its schema. Every member is enabled by default, zoom
                        included. The single-tool options `display_number` and
                        `enable_zoom` are not fields of a toolset entry — it carries only
                        `type`, `configs`, and `cache_control`; zoom is controlled
                        via `configs.zoom.enabled`.

                        - `Type ComputerToolset20260801`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Configs BetaComputerToolsetConfigs Optional`

                          Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                          - `Type BetaComputerTypeConfig Optional`

                            `type`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `CursorPosition BetaComputerCursorPositionConfig Optional`

                            `cursor_position`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `DoubleClick BetaComputerDoubleClickConfig Optional`

                            `double_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `HoldKey BetaComputerHoldKeyConfig Optional`

                            `hold_key`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Key BetaComputerKeyConfig Optional`

                            `key`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftClick BetaComputerLeftClickConfig Optional`

                            `left_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftClickDrag BetaComputerLeftClickDragConfig Optional`

                            `left_click_drag`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftMouseDown BetaComputerLeftMouseDownConfig Optional`

                            `left_mouse_down`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `LeftMouseUp BetaComputerLeftMouseUpConfig Optional`

                            `left_mouse_up`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `MiddleClick BetaComputerMiddleClickConfig Optional`

                            `middle_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `MouseMove BetaComputerMouseMoveConfig Optional`

                            `mouse_move`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `RightClick BetaComputerRightClickConfig Optional`

                            `right_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Screenshot BetaComputerScreenshotConfig Optional`

                            `screenshot`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Scroll BetaComputerScrollConfig Optional`

                            `scroll`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `TripleClick BetaComputerTripleClickConfig Optional`

                            `triple_click`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Wait BetaComputerWaitConfig Optional`

                            `wait`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                          - `Zoom BetaComputerZoomConfig Optional`

                            `zoom`'s config overrides.

                            - `DeferLoading bool Optional`

                              Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                            - `Enabled bool Optional`

                              Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                      - `type BetaToolTextEditor20250124`

                        - `Type TextEditor20250124`

                        - `Name StrReplaceEditor`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolTextEditor20250429`

                        - `Type TextEditor20250429`

                        - `Name StrReplaceBasedEditTool`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolTextEditor20250728`

                        - `Type TextEditor20250728`

                        - `Name StrReplaceBasedEditTool`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `InputExamples []map[string]any Optional`

                        - `MaxCharacters int64 Optional`

                          Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaWebSearchTool20250305`

                        - `Type WebSearch20250305`

                        - `Name WebSearch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `BlockedDomains []string Optional`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `UserLocation BetaUserLocation Optional`

                          Parameters for the user's location. Used to provide more relevant search results.

                          - `Type Approximate`

                          - `City string Optional`

                            The city of the user.

                            minLength: 1, maxLength: 255

                          - `Country string Optional`

                            The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                            minLength: 2, maxLength: 2

                          - `Region string Optional`

                            The region of the user.

                            minLength: 1, maxLength: 255

                          - `Timezone string Optional`

                            The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                            minLength: 1, maxLength: 255

                      - `type BetaWebFetchTool20250910`

                        - `Type WebFetch20250910`

                        - `Name WebFetch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          List of domains to allow fetching from

                        - `BlockedDomains []string Optional`

                          List of domains to block fetching from

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Citations BetaCitationsConfigParamResp Optional`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxContentTokens int64 Optional`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `URLSources BetaWebFetchURLSources Optional`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                          - `ClientToolResults BetaWebFetchURLSourcesClientToolResultsUnion Optional`

                            Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                            - `type BetaWebFetchURLSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                              - `Type All`

                            - `type BetaWebFetchURLSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                              - `Type None`

                            - `type BetaWebFetchURLSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                              - `Type Only`

                              - `Tools []BetaWebFetchURLSourceToolReference`

                                - `Type ToolReference`

                                - `Name string`

                            - `type BetaWebFetchURLSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                              - `Type Except`

                              - `Tools []BetaWebFetchURLSourceToolReference`

                                - `Type ToolReference`

                                - `Name string`

                          - `ServerToolResults BetaWebFetchURLSourcesServerToolResultsUnion Optional`

                            Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                            - `type BetaWebFetchURLSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `type BetaWebFetchURLSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                            - `type BetaWebFetchURLSourceOnly`

                              The tool filter variant under which only the named tools' results
                              contribute.

                            - `type BetaWebFetchURLSourceExcept`

                              The tool filter variant under which every result but the named
                              tools' contributes.

                          - `UserInput BetaWebFetchURLSourcesUserInputUnion Optional`

                            Whether URLs in user messages are fetchable: "all" or "none".

                            - `type BetaWebFetchURLSourceAll`

                              The `url_sources` variant under which a source contributes in
                              full: every result of the tool filter's source, or all user input.

                            - `type BetaWebFetchURLSourceNone`

                              The `url_sources` variant under which a source contributes nothing:
                              no result of the tool filter's source, or no user input.

                      - `type BetaWebSearchTool20260209`

                        - `Type WebSearch20260209`

                        - `Name WebSearch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `BlockedDomains []string Optional`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `UserLocation BetaUserLocation Optional`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `type BetaWebFetchTool20260209`

                        - `Type WebFetch20260209`

                        - `Name WebFetch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          List of domains to allow fetching from

                        - `BlockedDomains []string Optional`

                          List of domains to block fetching from

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Citations BetaCitationsConfigParamResp Optional`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxContentTokens int64 Optional`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `URLSources BetaWebFetchURLSources Optional`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `type BetaWebFetchTool20260309`

                        Web fetch tool with use_cache parameter for bypassing cached content.

                        - `Type WebFetch20260309`

                        - `Name WebFetch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          List of domains to allow fetching from

                        - `BlockedDomains []string Optional`

                          List of domains to block fetching from

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Citations BetaCitationsConfigParamResp Optional`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxContentTokens int64 Optional`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `URLSources BetaWebFetchURLSources Optional`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `UseCache bool Optional`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `type BetaWebSearchTool20260318`

                        - `Type WebSearch20260318`

                        - `Name WebSearch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                        - `BlockedDomains []string Optional`

                          If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `ResponseInclusion BetaWebSearchTool20260318ResponseInclusion Optional`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `const BetaWebSearchTool20260318ResponseInclusionFull BetaWebSearchTool20260318ResponseInclusion = "full"`

                          - `const BetaWebSearchTool20260318ResponseInclusionExcluded BetaWebSearchTool20260318ResponseInclusion = "excluded"`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `UserLocation BetaUserLocation Optional`

                          Parameters for the user's location. Used to provide more relevant search results.

                      - `type BetaWebFetchTool20260318`

                        - `Type WebFetch20260318`

                        - `Name WebFetch`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `AllowedDomains []string Optional`

                          List of domains to allow fetching from

                        - `BlockedDomains []string Optional`

                          List of domains to block fetching from

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Citations BetaCitationsConfigParamResp Optional`

                          Citations configuration for fetched documents. Citations are disabled by default.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxContentTokens int64 Optional`

                          Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                          minimum: 1

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `ResponseInclusion BetaWebFetchTool20260318ResponseInclusion Optional`

                          How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                          - `const BetaWebFetchTool20260318ResponseInclusionFull BetaWebFetchTool20260318ResponseInclusion = "full"`

                          - `const BetaWebFetchTool20260318ResponseInclusionExcluded BetaWebFetchTool20260318ResponseInclusion = "excluded"`

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                        - `URLSources BetaWebFetchURLSources Optional`

                          Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `UseCache bool Optional`

                          Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                      - `type BetaAdvisorTool20260301`

                        - `Type Advisor20260301`

                        - `Model Model`

                          The model that will complete your prompt.

                          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                          - `const ModelClaudeOpus5_6 Model = "claude-opus-5-6"`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `const ModelClaudeSonnet5_6 Model = "claude-sonnet-5-6"`

                            Efficient model for coding and agents

                          - `const ModelClaudeFable5_2 Model = "claude-fable-5-2"`

                            Built for the most ambitious work in coding, enterprise workflows, and the sciences

                          - `const ModelClaudeMythos5_2 Model = "claude-mythos-5-2"`

                            Built for the most demanding cybersecurity and life sciences research, available through verification programs

                          - `const ModelClaudeHaiku5_5 Model = "claude-haiku-5-5"`

                            Fastest model for high-volume, real-time tasks

                          - `const ModelClaudeSonnet5_5 Model = "claude-sonnet-5-5"`

                            Efficient model for coding and agents

                          - `const ModelClaudeFable5_1 Model = "claude-fable-5-1"`

                            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                          - `const ModelClaudeOpus5_5 Model = "claude-opus-5-5"`

                            Powerful intelligence for coding, knowledge work, and long-running agents

                          - `const ModelClaudeMythos5_1 Model = "claude-mythos-5-1"`

                            Our most capable model for cybersecurity and biology research, available through trusted access programs

                          - `const ModelClaudeSonnet5 Model = "claude-sonnet-5"`

                            Efficient model for coding and agents

                          - `const ModelClaudeFable5 Model = "claude-fable-5"`

                            Next generation of intelligence for the hardest knowledge work and coding problems

                          - `const ModelClaudeMythos5 Model = "claude-mythos-5"`

                            Most capable model for cybersecurity and biology research

                          - `const ModelClaudeOpus5 Model = "claude-opus-5"`

                            Powerful intelligence for long-running agents and coding

                          - `const ModelClaudeOpus4_8 Model = "claude-opus-4-8"`

                            Powerful intelligence for long-running agents and coding

                          - `const ModelClaudeOpus4_7 Model = "claude-opus-4-7"`

                            Powerful intelligence for long-running agents and coding

                          - `const ModelClaudeOpus4_6 Model = "claude-opus-4-6"`

                            Powerful intelligence for long-running agents and coding

                          - `const ModelClaudeSonnet4_6 Model = "claude-sonnet-4-6"`

                            Best combination of speed and intelligence

                          - `const ModelClaudeHaiku4_5 Model = "claude-haiku-4-5"`

                          - `const ModelClaudeHaiku4_5_20251001 Model = "claude-haiku-4-5-20251001"`

                          - `const ModelClaudeOpus4_5 Model = "claude-opus-4-5"`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                          - `const ModelClaudeOpus4_5_20251101 Model = "claude-opus-4-5-20251101"`

                            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                            Powerful intelligence for long-running agents and coding

                        - `Name Advisor`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Caching BetaCacheControlEphemeral Optional`

                          Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `MaxTokens int64 Optional`

                          Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                          minimum: 1024

                        - `MaxUses int64 Optional`

                          Maximum number of times the tool can be used in the API request.

                          minimum: 1

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolSearchToolBm25_20251119`

                        - `Type BetaToolSearchToolBm25_20251119Type`

                          - `const BetaToolSearchToolBm25_20251119TypeToolSearchToolBm25_20251119 BetaToolSearchToolBm25_20251119Type = "tool_search_tool_bm25_20251119"`

                          - `const BetaToolSearchToolBm25_20251119TypeToolSearchToolBm25 BetaToolSearchToolBm25_20251119Type = "tool_search_tool_bm25"`

                        - `Name ToolSearchToolBm25`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaToolSearchToolRegex20251119`

                        - `Type BetaToolSearchToolRegex20251119Type`

                          - `const BetaToolSearchToolRegex20251119TypeToolSearchToolRegex20251119 BetaToolSearchToolRegex20251119Type = "tool_search_tool_regex_20251119"`

                          - `const BetaToolSearchToolRegex20251119TypeToolSearchToolRegex BetaToolSearchToolRegex20251119Type = "tool_search_tool_regex"`

                        - `Name ToolSearchToolRegex`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `AllowedCallers []string Optional`

                          - `"direct"`

                          - `"code_execution_20250825"`

                          - `"code_execution_20260120"`

                          - `"code_execution_20260521"`

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `DeferLoading bool Optional`

                          If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                        - `Strict bool Optional`

                          When true, guarantees schema validation on tool names and inputs

                      - `type BetaMCPToolset`

                        Configuration for a group of tools from an MCP server.

                        Allows configuring enabled status and defer_loading for all tools
                        from an MCP server, with optional per-tool overrides.

                        - `Type MCPToolset`

                        - `MCPServerName string`

                          Name of the MCP server to configure tools for

                          minLength: 1, maxLength: 255

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `Configs map[string]BetaMCPToolConfig Optional`

                          Configuration overrides for specific tools, keyed by tool name

                          - `DeferLoading bool Optional`

                          - `Enabled bool Optional`

                        - `DefaultConfig BetaMCPToolDefaultConfig Optional`

                          Default configuration applied to all tools from this server

                          - `DeferLoading bool Optional`

                          - `Enabled bool Optional`

                        - `Tools []BetaMCPToolParamResp Optional`

                          The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                          - `InputSchema map[string]any`

                            The tool's input schema as the MCP server lists it, verbatim.

                          - `Name string`

                            The tool's name as the MCP server lists it (not prefixed with the server name).

                            minLength: 1

                          - `Description string Optional`

                            The tool's description as the MCP server lists it.

                      - `type BetaWaitTool20261101`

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

                        - `Type Wait20261101`

                        - `Name Wait`

                          Name of the tool.

                          This is how the tool will be called by the model and in `tool_use` blocks.

                        - `CacheControl BetaCacheControlEphemeral Optional`

                          Create a cache control breakpoint at this content block.

                        - `MaxWaitSeconds int64 Optional`

                          The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                          minimum: 1, maximum: 86400

                - `CacheControl BetaCacheControlEphemeralParam Optional`

                  Create a cache control breakpoint at this content block.

              - `type BetaRequestToolRemovalBlockParam`

                Mid-conversation directive to withdraw a tool.

                `tool` references a tool (or MCP toolset) by name: one declared in the
                request's `tools` or defined earlier in `messages`. It is no longer
                offered to the model from this point in the conversation onward.

                - `Type ToolRemoval`

                - `Tool BetaRequestToolRemovalBlockToolUnionParam`

                  - `type BetaToolChangeToolReferenceParam`

                    Reference to a single tool, by the name the model uses to call it: a
                    tool declared in `tools` or defined by an earlier `tool_addition`
                    block. Does not accept the composed `{server}_{name}` form the server
                    assigns to MCP-resolved tools; use `mcp_tool_reference` or
                    `mcp_toolset_reference` for those.

                  - `type BetaToolChangeMCPToolReferenceParam`

                    Reference to a single MCP tool by its server and remote name; the
                    same `server_name`/`name` pair `mcp_tool_use` carries.

                  - `type BetaToolChangeMCPToolsetReferenceParam`

                    Reference to every tool in the named MCP server's toolset.

                - `CacheControl BetaCacheControlEphemeralParam Optional`

                  Create a cache control breakpoint at this content block.

          - `type BetaRequestToolAdditionBlockParam`

            Mid-conversation directive to make a tool available.

            `tool` is a reference to a tool (or MCP toolset) declared in the
            request's `tools`. Under the `inline-tools-2026-09-15` beta it may
            instead be a reference to a tool defined earlier in `messages`, or a
            `tool_definition` object that carries an inline tool definition in
            `definition` (the same object a `tools` entry holds). An `mcp_toolset`
            definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
            offered to the model from this point in the conversation onward.

          - `type BetaRequestToolRemovalBlockParam`

            Mid-conversation directive to withdraw a tool.

            `tool` references a tool (or MCP toolset) by name: one declared in the
            request's `tools` or defined earlier in `messages`. It is no longer
            offered to the model from this point in the conversation onward.

          - `type BetaMCPToolListingBlockParam`

            The tool listing an MCP server returned while an earlier response was
            produced, as that response carried it. Send the assistant message back
            unchanged, this block included, and the server uses this listing for the
            matching `mcp_toolset` instead of asking the MCP server again.

            - `Type MCPToolListing`

            - `MCPServerName string`

              The name of the MCP server this listing came from, as `mcp_servers` declares it.

              minLength: 1, maxLength: 255

            - `Tools []BetaMCPToolParam`

              The server's tools, exactly as the response listed them.

              - `InputSchema map[string]any`

                The tool's input schema as the MCP server lists it, verbatim.

              - `Name string`

                The tool's name as the MCP server lists it (not prefixed with the server name).

                minLength: 1

              - `Description string Optional`

                The tool's description as the MCP server lists it.

          - `type BetaFallbackBlockParam`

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

            See the [refusals and fallback guide](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=go#continuing-the-conversation) to learn which blocks to keep.

            - `Type Fallback`

            - `From BetaFallbackInfoParam`

              Identifies one hop of a fallback transition.

              - `Model Model`

                The model that will complete your prompt.

                See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `To BetaFallbackInfoParam`

              Identifies one hop of a fallback transition.

            - `Trigger any Optional`

              The response block's `trigger`, echoed verbatim. Accepted and ignored by the server; any object or `null` is allowed.

      - `Role User`

    - `type BetaAssistantMessageParam`

      - `Content []BetaContentBlockParamUnion`

      - `Role Assistant`

    - `type BetaSystemMessageParam`

      - `Role System`

      - `ClearAt BetaSystemMessageParamClearAt Optional`

        How long this system message's text stays in front of the model. `"never"` (the default) renders it on every request that includes it. `"next_user_message"` renders it only for the user turn it follows: once a later `role: "user"` message exists in `messages` the message stays in the array (send it unchanged) but is no longer shown to the model. Only permitted on `role: "system"` messages.

        - `const BetaSystemMessageParamClearAtNextUserMessage BetaSystemMessageParamClearAt = "next_user_message"`

        - `const BetaSystemMessageParamClearAtNever BetaSystemMessageParamClearAt = "never"`

      - `Content []BetaSystemMessageParamContentUnion Optional`

        - `[]BetaSystemMessageParamContentUnion`

          - `type BetaTextBlockParam`

          - `type BetaRequestToolAdditionBlockParam`

            Mid-conversation directive to make a tool available.

            `tool` is a reference to a tool (or MCP toolset) declared in the
            request's `tools`. Under the `inline-tools-2026-09-15` beta it may
            instead be a reference to a tool defined earlier in `messages`, or a
            `tool_definition` object that carries an inline tool definition in
            `definition` (the same object a `tools` entry holds). An `mcp_toolset`
            definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
            offered to the model from this point in the conversation onward.

          - `type BetaRequestToolRemovalBlockParam`

            Mid-conversation directive to withdraw a tool.

            `tool` references a tool (or MCP toolset) by name: one declared in the
            request's `tools` or defined earlier in `messages`. It is no longer
            offered to the model from this point in the conversation onward.

      - `OutputConfig BetaSystemMessageOutputConfigParam Optional`

        Per-message output configuration on a role:"system" input message.

        Fields here apply per-turn; `format` remains top-level only. An
        empty `{}` is accepted on a message that carries content; a message
        with neither content nor output_config fields is rejected.

        - `Effort BetaSystemMessageOutputConfigEffort Optional`

          How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

          Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

          - `const BetaSystemMessageOutputConfigEffortLow BetaSystemMessageOutputConfigEffort = "low"`

          - `const BetaSystemMessageOutputConfigEffortMedium BetaSystemMessageOutputConfigEffort = "medium"`

          - `const BetaSystemMessageOutputConfigEffortHigh BetaSystemMessageOutputConfigEffort = "high"`

          - `const BetaSystemMessageOutputConfigEffortXhigh BetaSystemMessageOutputConfigEffort = "xhigh"`

          - `const BetaSystemMessageOutputConfigEffortMax BetaSystemMessageOutputConfigEffort = "max"`

  - `Model Model`

    The model that will complete your prompt.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

  - `BillingPolicy BetaBillingPolicyParam Optional`

    Declares which organization is billed for this request. `{"type": "billing_policy", "bill_to": "user_profile"}` bills the customer behind the user profile named in the `anthropic-user-profile-id` header, instead of your organization. If that customer has not linked an Anthropic organization to the profile, or has not allowed your organization to bill it, the request is rejected rather than billed to you. Omit the field, or send `"bill_to": "self"` (the default), to be billed as usual.

    Message Batches does not currently support billing the customer behind a user profile. In a batch, omit the field or send `"bill_to": "self"`. A request in a batch that sets `"bill_to": "user_profile"` gets an `errored` result with an `invalid_request_error`, nobody is billed for it, and the batch's other requests run as usual.

  - `CacheControl BetaCacheControlEphemeralParam Optional`

    Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

  - `Compaction BetaCompactionConfigParam Optional`

    Compaction configuration.

    When set on `POST /v1/messages`, the request is a compaction request: the conversation in `messages` is summarized and the response holds only the resulting `compaction` block (`stop_reason` `"compaction"`), which later requests send first in `messages` in place of the messages it summarizes. `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the count it returns is for the conversation in `messages` as sent. Cannot be combined with `context_management`.

  - `Container BetaMessageNewParamsContainerUnion Optional`

    Container identifier for reuse across requests.

    - `type BetaContainerParams`

      Container parameters with skills to be loaded.

      - `ID string Optional`

        Container id

      - `Skills []BetaSkillParams Optional`

        List of skills to load in the container

        maxItems: 20

        - `Type BetaSkillParamsType`

          Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

          - `const BetaSkillParamsTypeAnthropic BetaSkillParamsType = "anthropic"`

          - `const BetaSkillParamsTypeCustom BetaSkillParamsType = "custom"`

        - `SkillID string`

          Skill ID

          minLength: 1, maxLength: 64

        - `Version string Optional`

          Skill version or 'latest' for most recent version

          minLength: 1, maxLength: 64

    - `string`

  - `ContextManagement BetaContextManagementConfigParam Optional`

    Context management configuration.

    This allows you to control how Claude manages context across multiple requests, such as whether to clear function results or not.

  - `Diagnostics BetaDiagnosticsParam Optional`

    Request-level diagnostics. Supply `previous_message_id` to have the response include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence from that prior request.

  - `FallbackCreditToken BetaMessageNewParamsFallbackCreditTokenUnion Optional`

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

    - `string`

    - `type BetaFallbackCreditTokenParam`

      Object form of `fallback_credit_token`: the token plus a redemption
      mode.

      Requires `anthropic-beta: fallback-credit-2026-07-01`; without that
      header the field accepts the bare string only. The bare string and the
      mode-less object are equivalent (both select `strict`), so wrapping
      an existing token changes nothing by itself.

      - `Token string`

        The opaque `fallback_credit_token` from a prior refusal's `stop_details` — the same string the bare-string form carries.

        minLength: 1, maxLength: 2048

      - `Mode BetaFallbackCreditTokenParamMode Optional`

        How a failing token affects the retry. `strict` (the default, and the bare-string behavior): a failing redemption is a 400 and the retry is not served. `best_effort`: the retry is served either way — a token-layer failure no longer rejects the request; the retry proceeds at normal price and the outcome is reported on the response's `usage.fallback_credit`. Two failures stay hard in both modes: a malformed token, and combining `fallback_credit_token` with `fallbacks`.

        - `const BetaFallbackCreditTokenParamModeStrict BetaFallbackCreditTokenParamMode = "strict"`

        - `const BetaFallbackCreditTokenParamModeBestEffort BetaFallbackCreditTokenParamMode = "best_effort"`

  - `Fallbacks BetaFallbacksParamUnion Optional`

    Opt-in server-side retry on one or more substitute models when the requested model declines for policy reasons. Tried in order: if the first entry also declines, the second is tried, and so on. Some models don't support fallbacks; on those models, a list of fallback models returns a 400 error. See [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=go#server-side-fallback). The string "default" requests the requested model's server-defined default fallback configuration. On a model that doesn't support fallbacks, the request runs on the requested model alone, so a declined request stays declined.

  - `InferenceGeo param.Opt[string] Optional`

    Specifies the geographic region for inference processing. If not specified, the workspace's `default_inference_geo` is used.

  - `MCPServers []BetaRequestMCPServerURLDefinitionParam Optional`

    MCP servers to be utilized in this request

    maxItems: 20

    - `Type URL`

    - `Name string`

    - `URL string`

    - `AuthorizationToken string Optional`

    - `ToolConfiguration BetaRequestMCPServerToolConfigurationParam Optional`

      - `AllowedTools []string Optional`

      - `Enabled bool Optional`

  - `Metadata BetaMetadataParam Optional`

    An object describing metadata about the request.

  - `OutputConfig BetaOutputConfigParam Optional`

    Configuration options for the model's output, such as the output format.

  - `Resumption BetaResumptionParamUnion Optional`

    With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server timeout, `pause_turn` or a refusal leaves any incomplete block out of `content`, and `stop_details.resumption` says whether a token continues the turn. After a refusal, the token is for another model. `{"type": "disabled"}`, the default, returns no token.

  - `ServerTimeoutMinutes param.Opt[int64] Optional`

    How many minutes the server works on the request: an integer from 15 to 60. The default is 60. The value is an upper bound and is not precise. A request that is still running at the timeout ends in a `timeout_error`. With `resumption` enabled, it ends with `stop_reason: "server_timeout"` instead, unless it has no new output or the server cannot stop it cleanly. A client that enables `resumption` can set its own timeout to the same value.

    minimum: 15, maximum: 60

  - `ServiceTier BetaMessageNewParamsServiceTier Optional`

    Determines whether to use priority capacity (if available) or standard capacity for this request.

    Anthropic offers different levels of service for your API requests. See [service-tiers](https://platform.claude.com/docs/en/api/service-tiers?sdk_languages=go) for details.

    - `const BetaMessageNewParamsServiceTierAuto BetaMessageNewParamsServiceTier = "auto"`

    - `const BetaMessageNewParamsServiceTierStandardOnly BetaMessageNewParamsServiceTier = "standard_only"`

  - `Speed BetaMessageNewParamsSpeed Optional`

    The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

    Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=go) for which models.

    - `const BetaMessageNewParamsSpeedStandard BetaMessageNewParamsSpeed = "standard"`

    - `const BetaMessageNewParamsSpeedFast BetaMessageNewParamsSpeed = "fast"`

  - `StopSequences []string Optional`

    Custom text sequences that will cause the model to stop generating.

    Our models will normally stop when they have naturally completed their turn, which will result in a response `stop_reason` of `"end_turn"`.

    If you want the model to stop generating when it encounters custom strings of text, you can use the `stop_sequences` parameter. If the model encounters one of the custom sequences, the response `stop_reason` value will be `"stop_sequence"` and the response `stop_sequence` value will contain the matched stop sequence.

  - `System []BetaTextBlockParam Optional`

    System prompt.

    A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=go#give-claude-a-role).

    - `[]BetaTextBlockParam`

      - `Type Text`

      - `Text string`

        minLength: 1

      - `CacheControl BetaCacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations []BetaTextCitationParamUnion Optional`

  - `Thinking BetaThinkingConfigParamUnion Optional`

    Configuration for Claude's thinking.

    With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

    Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=go#configuring-thinking) for each model's behavior.

  - `Thread BetaMessageThreadParamUnion Optional`

    Server-held conversation state (a Thread). `{"type": "create"}` asks the server to hold this conversation's state under the response's `id`; `{"type": "continue", "previous_message_id": ...}` resumes from a previous response so only the new turn's messages are sent. The response shape is unchanged.

  - `ToolChoice BetaToolChoiceUnionParam Optional`

    How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

  - `Tools []BetaToolUnionParam Optional`

    Definitions of tools that the model may use.

    If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

    There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=go), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=go)).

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

    See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=go) for more details.

    - `type BetaToolParam`

    - `type BetaToolBash20241022`

    - `type BetaToolBash20250124`

    - `type BetaCodeExecutionTool20250522`

    - `type BetaCodeExecutionTool20250825`

    - `type BetaCodeExecutionTool20260120`

      A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

      REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

      See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=go#tool-versions) to learn what each tool version adds.

    - `type BetaCodeExecutionTool20260521`

      Code execution tool with REPL state persistence.

    - `type BetaBrowserToolset20260801`

      The browser toolset: a single `tools[]` entry (carrying no
      `name`) that declares the browser tool family. The model is served
      the family's tool with any members disabled via `configs` removed
      from its schema.

    - `type BetaToolComputerUse20241022`

    - `type BetaMemoryTool20250818`

    - `type BetaToolComputerUse20250124`

    - `type BetaToolTextEditor20241022`

    - `type BetaToolComputerUse20251124`

    - `type BetaComputerToolset20260801`

      The computer toolset: a single `tools[]` entry (carrying no
      `name`) that declares the computer tool family. The model is
      served the family's tool with any members disabled via `configs`
      removed from its schema. Every member is enabled by default, zoom
      included. The single-tool options `display_number` and
      `enable_zoom` are not fields of a toolset entry — it carries only
      `type`, `configs`, and `cache_control`; zoom is controlled
      via `configs.zoom.enabled`.

    - `type BetaToolTextEditor20250124`

    - `type BetaToolTextEditor20250429`

    - `type BetaToolTextEditor20250728`

    - `type BetaWebSearchTool20250305`

    - `type BetaWebFetchTool20250910`

    - `type BetaWebSearchTool20260209`

    - `type BetaWebFetchTool20260209`

    - `type BetaWebFetchTool20260309`

      Web fetch tool with use_cache parameter for bypassing cached content.

    - `type BetaWebSearchTool20260318`

    - `type BetaWebFetchTool20260318`

    - `type BetaAdvisorTool20260301`

    - `type BetaToolSearchToolBm25_20251119`

    - `type BetaToolSearchToolRegex20251119`

    - `type BetaMCPToolset`

      Configuration for a group of tools from an MCP server.

      Allows configuring enabled status and defer_loading for all tools
      from an MCP server, with optional per-tool overrides.

    - `type BetaWaitTool20261101`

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

  - `Betas []AnthropicBeta Optional` (header parameter)

    Optional header to specify the beta version(s) you want to use.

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

  - `UserProfileID param.Opt[string] Optional` (header parameter)

    The user profile ID to attribute this request to. Use when acting on behalf of a party other than your organization.

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

  - `OutputFormat BetaJSONOutputFormatParam Optional`

    **Deprecated**: Use `output_config.format` instead. This parameter will be removed in a future release.

    A schema to specify Claude's output format in responses. `output_config.format` replaces this parameter. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=go)

## Returns

- `type BetaMessage`

  - `Type Message`

    Object type.

    For Messages, this is always `"message"`.

    default: message

  - `ID string`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Container BetaContainer`

    Information about the container used in this request.

    This will be non-null if a container tool (e.g. code execution) was used.

    - `ID string`

      Identifier for the container used in this request

    - `ExpiresAt Time`

      The time at which the container will expire.

      format: date-time

    - `Skills []BetaContainerSkill`

      Skills loaded in the container

      - `Type BetaContainerSkillType`

        Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

        - `const BetaContainerSkillTypeAnthropic BetaContainerSkillType = "anthropic"`

        - `const BetaContainerSkillTypeCustom BetaContainerSkillType = "custom"`

      - `SkillID string`

        Skill ID

        minLength: 1, maxLength: 64

      - `Version string`

        The resolved version: a skill version ID for custom skills.

        minLength: 1, maxLength: 64

  - `Content []BetaContentBlockUnion`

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

    - `type BetaTextBlock`

      - `Type Text`

        default: text

      - `Citations []BetaTextCitationUnion`

        Citations supporting the text block.

        The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

        - `type BetaCitationCharLocation`

          - `Type CharLocation`

            default: char_location

          - `CitedText string`

          - `DocumentIndex int64`

            minimum: 0

          - `DocumentTitle string`

          - `EndCharIndex int64`

          - `FileID string`

          - `StartCharIndex int64`

            minimum: 0

        - `type BetaCitationPageLocation`

          - `Type PageLocation`

            default: page_location

          - `CitedText string`

          - `DocumentIndex int64`

            minimum: 0

          - `DocumentTitle string`

          - `EndPageNumber int64`

          - `FileID string`

          - `StartPageNumber int64`

            minimum: 1

        - `type BetaCitationContentBlockLocation`

          - `Type ContentBlockLocation`

            default: content_block_location

          - `CitedText string`

            The full text of the cited block range, concatenated.

            Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

          - `DocumentIndex int64`

            minimum: 0

          - `DocumentTitle string`

          - `EndBlockIndex int64`

            Exclusive 0-based end index of the cited block range in the source's `content` array.

            Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

          - `FileID string`

          - `StartBlockIndex int64`

            0-based index of the first cited block in the source's `content` array.

            minimum: 0

        - `type BetaCitationsWebSearchResultLocation`

          - `Type WebSearchResultLocation`

            default: web_search_result_location

          - `CitedText string`

          - `EncryptedIndex string`

          - `Title string`

            maxLength: 512

          - `URL string`

        - `type BetaCitationSearchResultLocation`

          - `Type SearchResultLocation`

            default: search_result_location

          - `CitedText string`

            The full text of the cited block range, concatenated.

            Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

          - `EndBlockIndex int64`

            Exclusive 0-based end index of the cited block range in the source's `content` array.

            Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

          - `SearchResultIndex int64`

            0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

            Counted separately from `document_index`; server-side web search results are not included in this count.

            minimum: 0

          - `Source string`

          - `StartBlockIndex int64`

            0-based index of the first cited block in the source's `content` array.

            minimum: 0

          - `Title string`

      - `Text string`

    - `type BetaThinkingBlock`

      - `Type Thinking`

        default: thinking

      - `Signature string`

        A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

        This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

        See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=go) for details.

      - `Thinking string`

        The text of Claude's thinking process for this block.

    - `type BetaRedactedThinkingBlock`

      - `Type RedactedThinking`

        default: redacted_thinking

      - `Data string`

        The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

        Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

        See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=go#redacted-thinking-blocks) for details.

    - `type BetaToolUseBlock`

      - `Type ToolUse`

        default: tool_use

      - `ID string`

        pattern: ^[a-zA-Z0-9_-]+$

      - `Input map[string]any`

      - `Name string`

        minLength: 1

      - `Caller BetaToolUseBlockCallerUnion Optional`

        - `type BetaDirectCaller`

          Tool invocation directly from the model.

          - `Type Direct`

        - `type BetaServerToolCaller`

          Tool invocation generated by a server-side tool.

          - `Type CodeExecution20250825`

          - `ToolID string`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `type BetaServerToolCaller20260120`

          - `Type CodeExecution20260120`

          - `ToolID string`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `ToolsetName string Optional`

        For a toolset member tool_use, the toolset family.

        minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

    - `type BetaServerToolUseBlock`

      - `Type ServerToolUse`

        default: server_tool_use

      - `ID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `Input map[string]any`

      - `Name BetaServerToolUseBlockName`

        - `const BetaServerToolUseBlockNameAdvisor BetaServerToolUseBlockName = "advisor"`

        - `const BetaServerToolUseBlockNameWebSearch BetaServerToolUseBlockName = "web_search"`

        - `const BetaServerToolUseBlockNameWebFetch BetaServerToolUseBlockName = "web_fetch"`

        - `const BetaServerToolUseBlockNameCodeExecution BetaServerToolUseBlockName = "code_execution"`

        - `const BetaServerToolUseBlockNameBashCodeExecution BetaServerToolUseBlockName = "bash_code_execution"`

        - `const BetaServerToolUseBlockNameTextEditorCodeExecution BetaServerToolUseBlockName = "text_editor_code_execution"`

        - `const BetaServerToolUseBlockNameToolSearchToolRegex BetaServerToolUseBlockName = "tool_search_tool_regex"`

        - `const BetaServerToolUseBlockNameToolSearchToolBm25 BetaServerToolUseBlockName = "tool_search_tool_bm25"`

      - `Caller BetaServerToolUseBlockCallerUnion Optional`

        - `type BetaDirectCaller`

          Tool invocation directly from the model.

        - `type BetaServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `type BetaServerToolCaller20260120`

    - `type BetaWebSearchToolResultBlock`

      - `Type WebSearchToolResult`

        default: web_search_tool_result

      - `Content BetaWebSearchToolResultBlockContentUnion`

        - `type BetaWebSearchToolResultErrorObject`

          - `Type WebSearchToolResultError`

            default: web_search_tool_result_error

          - `ErrorCode BetaWebSearchToolResultErrorCode`

            - `const BetaWebSearchToolResultErrorCodeInvalidToolInput BetaWebSearchToolResultErrorCode = "invalid_tool_input"`

            - `const BetaWebSearchToolResultErrorCodeUnavailable BetaWebSearchToolResultErrorCode = "unavailable"`

            - `const BetaWebSearchToolResultErrorCodeMaxUsesExceeded BetaWebSearchToolResultErrorCode = "max_uses_exceeded"`

            - `const BetaWebSearchToolResultErrorCodeTooManyRequests BetaWebSearchToolResultErrorCode = "too_many_requests"`

            - `const BetaWebSearchToolResultErrorCodeQueryTooLong BetaWebSearchToolResultErrorCode = "query_too_long"`

            - `const BetaWebSearchToolResultErrorCodeRequestTooLarge BetaWebSearchToolResultErrorCode = "request_too_large"`

        - `[]BetaWebSearchResultBlock`

          - `Type WebSearchResult`

            default: web_search_result

          - `EncryptedContent string`

          - `PageAge string`

          - `Title string`

          - `URL string`

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `Caller BetaWebSearchToolResultBlockCallerUnion Optional`

        - `type BetaDirectCaller`

          Tool invocation directly from the model.

        - `type BetaServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `type BetaServerToolCaller20260120`

    - `type BetaWebFetchToolResultBlock`

      - `Type WebFetchToolResult`

        default: web_fetch_tool_result

      - `Content BetaWebFetchToolResultBlockContentUnion`

        - `type BetaWebFetchToolResultErrorBlock`

          - `Type WebFetchToolResultError`

            default: web_fetch_tool_result_error

          - `ErrorCode BetaWebFetchToolResultErrorCode`

            - `const BetaWebFetchToolResultErrorCodeInvalidToolInput BetaWebFetchToolResultErrorCode = "invalid_tool_input"`

            - `const BetaWebFetchToolResultErrorCodeURLTooLong BetaWebFetchToolResultErrorCode = "url_too_long"`

            - `const BetaWebFetchToolResultErrorCodeURLNotAllowed BetaWebFetchToolResultErrorCode = "url_not_allowed"`

            - `const BetaWebFetchToolResultErrorCodeURLNotInPriorContext BetaWebFetchToolResultErrorCode = "url_not_in_prior_context"`

            - `const BetaWebFetchToolResultErrorCodeURLNotAccessible BetaWebFetchToolResultErrorCode = "url_not_accessible"`

            - `const BetaWebFetchToolResultErrorCodeUnsupportedContentType BetaWebFetchToolResultErrorCode = "unsupported_content_type"`

            - `const BetaWebFetchToolResultErrorCodeTooManyRequests BetaWebFetchToolResultErrorCode = "too_many_requests"`

            - `const BetaWebFetchToolResultErrorCodeMaxUsesExceeded BetaWebFetchToolResultErrorCode = "max_uses_exceeded"`

            - `const BetaWebFetchToolResultErrorCodeUnavailable BetaWebFetchToolResultErrorCode = "unavailable"`

            - `const BetaWebFetchToolResultErrorCodeContentTooLarge BetaWebFetchToolResultErrorCode = "content_too_large"`

        - `type BetaWebFetchBlock`

          - `Type WebFetchResult`

            default: web_fetch_result

          - `Content BetaDocumentBlock`

            - `Type Document`

              default: document

            - `Citations BetaCitationConfig`

              Citation configuration for the document

              - `Enabled bool`

                default: false

            - `Source BetaDocumentBlockSourceUnion`

              - `type BetaBase64PDFSource`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType ApplicationPDF`

              - `type BetaPlainTextSource`

                - `Type Text`

                - `Data string`

                - `MediaType TextPlain`

            - `Title string`

              The title of the document

          - `RetrievedAt string`

            ISO 8601 timestamp when the content was retrieved

          - `URL string`

            Fetched content URL

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `Caller BetaWebFetchToolResultBlockCallerUnion Optional`

        - `type BetaDirectCaller`

          Tool invocation directly from the model.

        - `type BetaServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `type BetaServerToolCaller20260120`

    - `type BetaAdvisorToolResultBlock`

      - `Type AdvisorToolResult`

        default: advisor_tool_result

      - `Content BetaAdvisorToolResultBlockContentUnion`

        - `type BetaAdvisorToolResultErrorObject`

          - `Type AdvisorToolResultError`

            default: advisor_tool_result_error

          - `ErrorCode BetaAdvisorToolResultErrorObjectErrorCode`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeMaxUsesExceeded BetaAdvisorToolResultErrorObjectErrorCode = "max_uses_exceeded"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodePromptTooLong BetaAdvisorToolResultErrorObjectErrorCode = "prompt_too_long"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeTooManyRequests BetaAdvisorToolResultErrorObjectErrorCode = "too_many_requests"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeOverloaded BetaAdvisorToolResultErrorObjectErrorCode = "overloaded"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeUnavailable BetaAdvisorToolResultErrorObjectErrorCode = "unavailable"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeExecutionTimeExceeded BetaAdvisorToolResultErrorObjectErrorCode = "execution_time_exceeded"`

            - `const BetaAdvisorToolResultErrorObjectErrorCodeModelNotFound BetaAdvisorToolResultErrorObjectErrorCode = "model_not_found"`

        - `type BetaAdvisorResultBlock`

          - `Type AdvisorResult`

            default: advisor_result

          - `StopReason string`

            The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`). `max_tokens` indicates the advisor's output was truncated at the tool's `max_tokens` value or the advisor model's policy cap.

          - `Text string`

        - `type BetaAdvisorRedactedResultBlock`

          - `Type AdvisorRedactedResult`

            default: advisor_redacted_result

          - `EncryptedContent string`

            Opaque blob containing the advisor's output. Round-trip verbatim; do not inspect or modify.

          - `StopReason string`

            The advisor sub-inference's stop reason (same values as the top-level message `stop_reason`).

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `type BetaCodeExecutionToolResultBlock`

      - `Type CodeExecutionToolResult`

        default: code_execution_tool_result

      - `Content BetaCodeExecutionToolResultBlockContentUnion`

        - `type BetaCodeExecutionToolResultErrorObject`

          - `Type CodeExecutionToolResultError`

            default: code_execution_tool_result_error

          - `ErrorCode BetaCodeExecutionToolResultErrorCode`

            - `const BetaCodeExecutionToolResultErrorCodeInvalidToolInput BetaCodeExecutionToolResultErrorCode = "invalid_tool_input"`

            - `const BetaCodeExecutionToolResultErrorCodeUnavailable BetaCodeExecutionToolResultErrorCode = "unavailable"`

            - `const BetaCodeExecutionToolResultErrorCodeTooManyRequests BetaCodeExecutionToolResultErrorCode = "too_many_requests"`

            - `const BetaCodeExecutionToolResultErrorCodeExecutionTimeExceeded BetaCodeExecutionToolResultErrorCode = "execution_time_exceeded"`

        - `type BetaCodeExecutionResultBlock`

          - `Type CodeExecutionResult`

            default: code_execution_result

          - `Content []BetaCodeExecutionOutputBlock`

            - `Type CodeExecutionOutput`

              default: code_execution_output

            - `FileID string`

          - `ReturnCode int64`

          - `Stderr string`

          - `Stdout string`

        - `type BetaEncryptedCodeExecutionResultBlock`

          The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

          The API returns this block in place of `code_execution_result` when the code called the web search tool.

          See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=go) to learn more about programmatic tool calling.

          - `Type EncryptedCodeExecutionResult`

            default: encrypted_code_execution_result

          - `Content []BetaCodeExecutionOutputBlock`

            - `Type CodeExecutionOutput`

              default: code_execution_output

            - `FileID string`

          - `EncryptedStdout string`

          - `ReturnCode int64`

          - `Stderr string`

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `type BetaBashCodeExecutionToolResultBlock`

      - `Type BashCodeExecutionToolResult`

        default: bash_code_execution_tool_result

      - `Content BetaBashCodeExecutionToolResultBlockContentUnion`

        - `type BetaBashCodeExecutionToolResultErrorObject`

          - `Type BashCodeExecutionToolResultError`

            default: bash_code_execution_tool_result_error

          - `ErrorCode BetaBashCodeExecutionToolResultErrorObjectErrorCode`

            - `const BetaBashCodeExecutionToolResultErrorObjectErrorCodeInvalidToolInput BetaBashCodeExecutionToolResultErrorObjectErrorCode = "invalid_tool_input"`

            - `const BetaBashCodeExecutionToolResultErrorObjectErrorCodeUnavailable BetaBashCodeExecutionToolResultErrorObjectErrorCode = "unavailable"`

            - `const BetaBashCodeExecutionToolResultErrorObjectErrorCodeTooManyRequests BetaBashCodeExecutionToolResultErrorObjectErrorCode = "too_many_requests"`

            - `const BetaBashCodeExecutionToolResultErrorObjectErrorCodeExecutionTimeExceeded BetaBashCodeExecutionToolResultErrorObjectErrorCode = "execution_time_exceeded"`

            - `const BetaBashCodeExecutionToolResultErrorObjectErrorCodeOutputFileTooLarge BetaBashCodeExecutionToolResultErrorObjectErrorCode = "output_file_too_large"`

        - `type BetaBashCodeExecutionResultBlock`

          - `Type BashCodeExecutionResult`

            default: bash_code_execution_result

          - `Content []BetaBashCodeExecutionOutputBlock`

            - `Type BashCodeExecutionOutput`

              default: bash_code_execution_output

            - `FileID string`

          - `ReturnCode int64`

          - `Stderr string`

          - `Stdout string`

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `type BetaTextEditorCodeExecutionToolResultBlock`

      - `Type TextEditorCodeExecutionToolResult`

        default: text_editor_code_execution_tool_result

      - `Content BetaTextEditorCodeExecutionToolResultBlockContentUnion`

        - `type BetaTextEditorCodeExecutionToolResultErrorObject`

          - `Type TextEditorCodeExecutionToolResultError`

            default: text_editor_code_execution_tool_result_error

          - `ErrorCode BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode`

            - `const BetaTextEditorCodeExecutionToolResultErrorObjectErrorCodeInvalidToolInput BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode = "invalid_tool_input"`

            - `const BetaTextEditorCodeExecutionToolResultErrorObjectErrorCodeUnavailable BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode = "unavailable"`

            - `const BetaTextEditorCodeExecutionToolResultErrorObjectErrorCodeTooManyRequests BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode = "too_many_requests"`

            - `const BetaTextEditorCodeExecutionToolResultErrorObjectErrorCodeExecutionTimeExceeded BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode = "execution_time_exceeded"`

            - `const BetaTextEditorCodeExecutionToolResultErrorObjectErrorCodeFileNotFound BetaTextEditorCodeExecutionToolResultErrorObjectErrorCode = "file_not_found"`

          - `ErrorMessage string`

        - `type BetaTextEditorCodeExecutionViewResultBlock`

          - `Type TextEditorCodeExecutionViewResult`

            default: text_editor_code_execution_view_result

          - `Content string`

          - `FileType BetaTextEditorCodeExecutionViewResultBlockFileType`

            - `const BetaTextEditorCodeExecutionViewResultBlockFileTypeText BetaTextEditorCodeExecutionViewResultBlockFileType = "text"`

            - `const BetaTextEditorCodeExecutionViewResultBlockFileTypeImage BetaTextEditorCodeExecutionViewResultBlockFileType = "image"`

            - `const BetaTextEditorCodeExecutionViewResultBlockFileTypePDF BetaTextEditorCodeExecutionViewResultBlockFileType = "pdf"`

          - `NumLines int64`

          - `StartLine int64`

          - `TotalLines int64`

        - `type BetaTextEditorCodeExecutionCreateResultBlock`

          - `Type TextEditorCodeExecutionCreateResult`

            default: text_editor_code_execution_create_result

          - `IsFileUpdate bool`

        - `type BetaTextEditorCodeExecutionStrReplaceResultBlock`

          - `Type TextEditorCodeExecutionStrReplaceResult`

            default: text_editor_code_execution_str_replace_result

          - `Lines []string`

          - `NewLines int64`

          - `NewStart int64`

          - `OldLines int64`

          - `OldStart int64`

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `type BetaToolSearchToolResultBlock`

      - `Type ToolSearchToolResult`

        default: tool_search_tool_result

      - `Content BetaToolSearchToolResultBlockContentUnion`

        - `type BetaToolSearchToolResultErrorObject`

          - `Type ToolSearchToolResultError`

            default: tool_search_tool_result_error

          - `ErrorCode BetaToolSearchToolResultErrorObjectErrorCode`

            - `const BetaToolSearchToolResultErrorObjectErrorCodeInvalidToolInput BetaToolSearchToolResultErrorObjectErrorCode = "invalid_tool_input"`

            - `const BetaToolSearchToolResultErrorObjectErrorCodeUnavailable BetaToolSearchToolResultErrorObjectErrorCode = "unavailable"`

            - `const BetaToolSearchToolResultErrorObjectErrorCodeTooManyRequests BetaToolSearchToolResultErrorObjectErrorCode = "too_many_requests"`

            - `const BetaToolSearchToolResultErrorObjectErrorCodeExecutionTimeExceeded BetaToolSearchToolResultErrorObjectErrorCode = "execution_time_exceeded"`

          - `ErrorMessage string`

        - `type BetaToolSearchToolSearchResultBlock`

          - `Type ToolSearchToolSearchResult`

            default: tool_search_tool_search_result

          - `ToolReferences []BetaToolReferenceBlock`

            - `Type ToolReference`

              default: tool_reference

            - `ToolName string`

              minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

      - `ToolUseID string`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `type BetaMCPToolUseBlock`

      - `Type MCPToolUse`

        default: mcp_tool_use

      - `ID string`

        pattern: ^[a-zA-Z0-9_-]+$

      - `Input map[string]any`

      - `Name string`

        The name of the MCP tool

      - `ServerName string`

        The name of the MCP server

    - `type BetaMCPToolResultBlock`

      - `Type MCPToolResult`

        default: mcp_tool_result

      - `Content BetaMCPToolResultBlockContentUnion`

        - `string`

        - `[]BetaMCPToolResultContentUnion`

          - `type BetaTextBlock`

          - `type BetaMCPToolResultImageBlock`

            An image that an MCP tool returned. A `text` block takes the place of an image that is left out.

            - `Type Image`

              default: image

            - `Source BetaMCPToolResultImageBlockSourceUnion`

              The image's media type and base64 data.

              - `type BetaBase64ImageSource`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType BetaBase64ImageSourceMediaType`

                  - `const BetaBase64ImageSourceMediaTypeImageJPEG BetaBase64ImageSourceMediaType = "image/jpeg"`

                  - `const BetaBase64ImageSourceMediaTypeImagePNG BetaBase64ImageSourceMediaType = "image/png"`

                  - `const BetaBase64ImageSourceMediaTypeImageGIF BetaBase64ImageSourceMediaType = "image/gif"`

                  - `const BetaBase64ImageSourceMediaTypeImageWebP BetaBase64ImageSourceMediaType = "image/webp"`

      - `IsError bool`

        default: false

      - `ToolUseID string`

        pattern: ^[a-zA-Z0-9_-]+$

    - `type BetaContainerUploadBlock`

      Response model for a file uploaded to the container.

      - `Type ContainerUpload`

        default: container_upload

      - `FileID string`

    - `type BetaCompactionBlock`

      A summary that stands in for the messages it summarizes.

      A block that carries a `signature` (the compact-2026-09-04 beta) never has
      null content. A block without a `signature` has null content when no
      summary was produced. A block with null content can be sent back as
      returned, and the server ignores it.

      - `Type Compaction`

        default: compaction

      - `Content string`

        The summary text, or null when no summary was produced. Never null on a block that carries a `signature`.

      - `EncryptedContent string`

        Opaque metadata from prior compaction, to be round-tripped verbatim

      - `Signature string Optional`

        Signature over the summary, to be sent back with the block verbatim

      - `ToolChanges []BetaCompactionBlockToolChangeUnion Optional`

        Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that take the request's `tools` to the tool set in effect when the summarized messages end. Absent, never `[]`, when those messages held no tool block or the server did not record the changes. The request's `tools` then apply after the summary, and a caller that still needs the changes sends them itself in a `role: "system"` message after the block. Send the block back unchanged. `null` and `[]` sent back mean absent.

        - `type BetaResponseToolAdditionBlock`

          An entry of a `compaction` block's `tool_changes`: a tool the
          compacted range made available, as a reference to a `tools` entry or
          MCP toolset, or as the tool definition in effect at the end of the
          range, by value. Send it back unchanged.

          - `Type ToolAddition`

            default: tool_addition

          - `Tool BetaResponseToolAdditionBlockToolUnion`

            The tool made available: a reference to a `tools` entry or MCP toolset, or a `tool_definition` carrying the definition by value.

            - `type BetaResponseToolChangeToolReference`

              Reference to a single tool, by the name the model uses to call it, as
              a `compaction` block's `tool_changes` entry reports it: a tool
              declared in `tools` or defined by an earlier `tool_addition` block.
              Send it back unchanged with the block.

              - `Type ToolReference`

                default: tool_reference

              - `Name string`

            - `type BetaResponseToolChangeMCPToolReference`

              Reference to a single MCP tool, by its server and its name on that
              server, as a `compaction` block's `tool_changes` entry reports it.
              Send it back unchanged with the block.

              - `Type MCPToolReference`

                default: mcp_tool_reference

              - `Name string`

              - `ServerName string`

            - `type BetaResponseToolChangeMCPToolsetReference`

              Reference to every tool in the named MCP server's toolset, as a
              `compaction` block's `tool_changes` entry reports it. Send it back
              unchanged with the block.

              - `Type MCPToolsetReference`

                default: mcp_toolset_reference

              - `ServerName string`

            - `type BetaToolChangeToolDefinition`

              A tool defined by value, as a `compaction` block's `tool_changes` entry
              reports it: `definition` is the tool's definition as it was sent, in the
              form of a `tools` entry, without `cache_control`. Send it back unchanged
              with the block.

              - `Type ToolDefinition`

                default: tool_definition

              - `Definition BetaResponseToolUnion`

                - `type BetaResponseTool`

                  A custom tool definition, as sent.

                  - `Type BetaResponseToolType Optional`

                  - `InputSchema BetaResponseToolInputSchema`

                    [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                    This defines the shape of the `input` that your tool accepts and that the model will produce.

                    - `Type Object`

                    - `Properties map[string]any Optional`

                    - `Required []string Optional`

                  - `Name string`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                    minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Description string Optional`

                    Description of what this tool does.

                    Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                  - `EagerInputStreaming bool Optional`

                    Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolBash20241022`

                  - `Type Bash20241022`

                  - `Name Bash`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                    - `Type Ephemeral`

                    - `TTL BetaCacheControlEphemeralTTL Optional`

                      The time-to-live for the cache control breakpoint.

                      This may be one the following values:

                      - `5m`: 5 minutes
                      - `1h`: 1 hour

                      Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=go) for details.

                      - `const BetaCacheControlEphemeralTTLTTL5m BetaCacheControlEphemeralTTL = "5m"`

                      - `const BetaCacheControlEphemeralTTLTTL1h BetaCacheControlEphemeralTTL = "1h"`

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolBash20250124`

                  - `Type Bash20250124`

                  - `Name Bash`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaCodeExecutionTool20250522`

                  - `Type CodeExecution20250522`

                  - `Name CodeExecution`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaCodeExecutionTool20250825`

                  - `Type CodeExecution20250825`

                  - `Name CodeExecution`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaCodeExecutionTool20260120`

                  A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                  REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                  See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=go#tool-versions) to learn what each tool version adds.

                  - `Type CodeExecution20260120`

                  - `Name CodeExecution`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaCodeExecutionTool20260521`

                  Code execution tool with REPL state persistence.

                  - `Type CodeExecution20260521`

                  - `Name CodeExecution`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaBrowserToolset20260801`

                  The browser toolset: a single `tools[]` entry (carrying no
                  `name`) that declares the browser tool family. The model is served
                  the family's tool with any members disabled via `configs` removed
                  from its schema.

                  - `Type BrowserToolset20260801`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Configs BetaBrowserToolsetConfigs Optional`

                    Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                    - `Type BetaBrowserTypeConfig Optional`

                      `type`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `CloseTab BetaBrowserCloseTabConfig Optional`

                      `close_tab`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `DoubleClick BetaBrowserDoubleClickConfig Optional`

                      `double_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `FileUpload BetaBrowserFileUploadConfig Optional`

                      `file_upload`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Find BetaBrowserFindConfig Optional`

                      `find`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `FormInput BetaBrowserFormInputConfig Optional`

                      `form_input`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `GetPageText BetaBrowserGetPageTextConfig Optional`

                      `get_page_text`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `HoldKey BetaBrowserHoldKeyConfig Optional`

                      `hold_key`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Hover BetaBrowserHoverConfig Optional`

                      `hover`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `JavascriptExec BetaBrowserJavascriptExecConfig Optional`

                      `javascript_exec`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Key BetaBrowserKeyConfig Optional`

                      `key`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftClick BetaBrowserLeftClickConfig Optional`

                      `left_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftClickDrag BetaBrowserLeftClickDragConfig Optional`

                      `left_click_drag`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftMouseDown BetaBrowserLeftMouseDownConfig Optional`

                      `left_mouse_down`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftMouseUp BetaBrowserLeftMouseUpConfig Optional`

                      `left_mouse_up`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `ListTabs BetaBrowserListTabsConfig Optional`

                      `list_tabs`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `MiddleClick BetaBrowserMiddleClickConfig Optional`

                      `middle_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `MouseMove BetaBrowserMouseMoveConfig Optional`

                      `mouse_move`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Navigate BetaBrowserNavigateConfig Optional`

                      `navigate`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `NewTab BetaBrowserNewTabConfig Optional`

                      `new_tab`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `ReadConsole BetaBrowserReadConsoleConfig Optional`

                      `read_console`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `ReadNetwork BetaBrowserReadNetworkConfig Optional`

                      `read_network`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `ReadPage BetaBrowserReadPageConfig Optional`

                      `read_page`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `RightClick BetaBrowserRightClickConfig Optional`

                      `right_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Screenshot BetaBrowserScreenshotConfig Optional`

                      `screenshot`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Scroll BetaBrowserScrollConfig Optional`

                      `scroll`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `ScrollTo BetaBrowserScrollToConfig Optional`

                      `scroll_to`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `SwitchTab BetaBrowserSwitchTabConfig Optional`

                      `switch_tab`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `TripleClick BetaBrowserTripleClickConfig Optional`

                      `triple_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Wait BetaBrowserWaitConfig Optional`

                      `wait`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Zoom BetaBrowserZoomConfig Optional`

                      `zoom`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                - `type BetaToolComputerUse20241022`

                  - `Type Computer20241022`

                  - `DisplayHeightPx int64`

                    The height of the display in pixels.

                    minimum: 1

                  - `DisplayWidthPx int64`

                    The width of the display in pixels.

                    minimum: 1

                  - `Name Computer`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `DisplayNumber int64 Optional`

                    The X11 display number (e.g. 0, 1) for the display.

                    minimum: 0

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaMemoryTool20250818`

                  - `Type Memory20250818`

                  - `Name Memory`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolComputerUse20250124`

                  - `Type Computer20250124`

                  - `DisplayHeightPx int64`

                    The height of the display in pixels.

                    minimum: 1

                  - `DisplayWidthPx int64`

                    The width of the display in pixels.

                    minimum: 1

                  - `Name Computer`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `DisplayNumber int64 Optional`

                    The X11 display number (e.g. 0, 1) for the display.

                    minimum: 0

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolTextEditor20241022`

                  - `Type TextEditor20241022`

                  - `Name StrReplaceEditor`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolComputerUse20251124`

                  - `Type Computer20251124`

                  - `DisplayHeightPx int64`

                    The height of the display in pixels.

                    minimum: 1

                  - `DisplayWidthPx int64`

                    The width of the display in pixels.

                    minimum: 1

                  - `Name Computer`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `DisplayNumber int64 Optional`

                    The X11 display number (e.g. 0, 1) for the display.

                    minimum: 0

                  - `EnableZoom bool Optional`

                    Whether to enable an action to take a zoomed-in screenshot of the screen.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaComputerToolset20260801`

                  The computer toolset: a single `tools[]` entry (carrying no
                  `name`) that declares the computer tool family. The model is
                  served the family's tool with any members disabled via `configs`
                  removed from its schema. Every member is enabled by default, zoom
                  included. The single-tool options `display_number` and
                  `enable_zoom` are not fields of a toolset entry — it carries only
                  `type`, `configs`, and `cache_control`; zoom is controlled
                  via `configs.zoom.enabled`.

                  - `Type ComputerToolset20260801`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Configs BetaComputerToolsetConfigs Optional`

                    Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                    - `Type BetaComputerTypeConfig Optional`

                      `type`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `CursorPosition BetaComputerCursorPositionConfig Optional`

                      `cursor_position`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `DoubleClick BetaComputerDoubleClickConfig Optional`

                      `double_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `HoldKey BetaComputerHoldKeyConfig Optional`

                      `hold_key`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Key BetaComputerKeyConfig Optional`

                      `key`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftClick BetaComputerLeftClickConfig Optional`

                      `left_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftClickDrag BetaComputerLeftClickDragConfig Optional`

                      `left_click_drag`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftMouseDown BetaComputerLeftMouseDownConfig Optional`

                      `left_mouse_down`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `LeftMouseUp BetaComputerLeftMouseUpConfig Optional`

                      `left_mouse_up`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `MiddleClick BetaComputerMiddleClickConfig Optional`

                      `middle_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `MouseMove BetaComputerMouseMoveConfig Optional`

                      `mouse_move`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `RightClick BetaComputerRightClickConfig Optional`

                      `right_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Screenshot BetaComputerScreenshotConfig Optional`

                      `screenshot`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Scroll BetaComputerScrollConfig Optional`

                      `scroll`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `TripleClick BetaComputerTripleClickConfig Optional`

                      `triple_click`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Wait BetaComputerWaitConfig Optional`

                      `wait`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `Zoom BetaComputerZoomConfig Optional`

                      `zoom`'s config overrides.

                      - `DeferLoading bool Optional`

                        Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                      - `Enabled bool Optional`

                        Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                - `type BetaToolTextEditor20250124`

                  - `Type TextEditor20250124`

                  - `Name StrReplaceEditor`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolTextEditor20250429`

                  - `Type TextEditor20250429`

                  - `Name StrReplaceBasedEditTool`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolTextEditor20250728`

                  - `Type TextEditor20250728`

                  - `Name StrReplaceBasedEditTool`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `InputExamples []map[string]any Optional`

                  - `MaxCharacters int64 Optional`

                    Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaWebSearchTool20250305`

                  - `Type WebSearch20250305`

                  - `Name WebSearch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                  - `BlockedDomains []string Optional`

                    If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `UserLocation BetaUserLocation Optional`

                    Parameters for the user's location. Used to provide more relevant search results.

                    - `Type Approximate`

                    - `City string Optional`

                      The city of the user.

                      minLength: 1, maxLength: 255

                    - `Country string Optional`

                      The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                      minLength: 2, maxLength: 2

                    - `Region string Optional`

                      The region of the user.

                      minLength: 1, maxLength: 255

                    - `Timezone string Optional`

                      The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                      minLength: 1, maxLength: 255

                - `type BetaWebFetchTool20250910`

                  - `Type WebFetch20250910`

                  - `Name WebFetch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    List of domains to allow fetching from

                  - `BlockedDomains []string Optional`

                    List of domains to block fetching from

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Citations BetaCitationsConfigParamResp Optional`

                    Citations configuration for fetched documents. Citations are disabled by default.

                    - `Enabled bool Optional`

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxContentTokens int64 Optional`

                    Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                    minimum: 1

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `URLSources BetaWebFetchURLSources Optional`

                    Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                    - `ClientToolResults BetaWebFetchURLSourcesClientToolResultsUnion Optional`

                      Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                      - `type BetaWebFetchURLSourceAll`

                        The `url_sources` variant under which a source contributes in
                        full: every result of the tool filter's source, or all user input.

                        - `Type All`

                      - `type BetaWebFetchURLSourceNone`

                        The `url_sources` variant under which a source contributes nothing:
                        no result of the tool filter's source, or no user input.

                        - `Type None`

                      - `type BetaWebFetchURLSourceOnly`

                        The tool filter variant under which only the named tools' results
                        contribute.

                        - `Type Only`

                        - `Tools []BetaWebFetchURLSourceToolReference`

                          - `Type ToolReference`

                          - `Name string`

                      - `type BetaWebFetchURLSourceExcept`

                        The tool filter variant under which every result but the named
                        tools' contributes.

                        - `Type Except`

                        - `Tools []BetaWebFetchURLSourceToolReference`

                          - `Type ToolReference`

                          - `Name string`

                    - `ServerToolResults BetaWebFetchURLSourcesServerToolResultsUnion Optional`

                      Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                      - `type BetaWebFetchURLSourceAll`

                        The `url_sources` variant under which a source contributes in
                        full: every result of the tool filter's source, or all user input.

                      - `type BetaWebFetchURLSourceNone`

                        The `url_sources` variant under which a source contributes nothing:
                        no result of the tool filter's source, or no user input.

                      - `type BetaWebFetchURLSourceOnly`

                        The tool filter variant under which only the named tools' results
                        contribute.

                      - `type BetaWebFetchURLSourceExcept`

                        The tool filter variant under which every result but the named
                        tools' contributes.

                    - `UserInput BetaWebFetchURLSourcesUserInputUnion Optional`

                      Whether URLs in user messages are fetchable: "all" or "none".

                      - `type BetaWebFetchURLSourceAll`

                        The `url_sources` variant under which a source contributes in
                        full: every result of the tool filter's source, or all user input.

                      - `type BetaWebFetchURLSourceNone`

                        The `url_sources` variant under which a source contributes nothing:
                        no result of the tool filter's source, or no user input.

                - `type BetaWebSearchTool20260209`

                  - `Type WebSearch20260209`

                  - `Name WebSearch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                  - `BlockedDomains []string Optional`

                    If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `UserLocation BetaUserLocation Optional`

                    Parameters for the user's location. Used to provide more relevant search results.

                - `type BetaWebFetchTool20260209`

                  - `Type WebFetch20260209`

                  - `Name WebFetch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    List of domains to allow fetching from

                  - `BlockedDomains []string Optional`

                    List of domains to block fetching from

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Citations BetaCitationsConfigParamResp Optional`

                    Citations configuration for fetched documents. Citations are disabled by default.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxContentTokens int64 Optional`

                    Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                    minimum: 1

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `URLSources BetaWebFetchURLSources Optional`

                    Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                - `type BetaWebFetchTool20260309`

                  Web fetch tool with use_cache parameter for bypassing cached content.

                  - `Type WebFetch20260309`

                  - `Name WebFetch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    List of domains to allow fetching from

                  - `BlockedDomains []string Optional`

                    List of domains to block fetching from

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Citations BetaCitationsConfigParamResp Optional`

                    Citations configuration for fetched documents. Citations are disabled by default.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxContentTokens int64 Optional`

                    Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                    minimum: 1

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `URLSources BetaWebFetchURLSources Optional`

                    Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                  - `UseCache bool Optional`

                    Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                - `type BetaWebSearchTool20260318`

                  - `Type WebSearch20260318`

                  - `Name WebSearch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                  - `BlockedDomains []string Optional`

                    If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `ResponseInclusion BetaWebSearchTool20260318ResponseInclusion Optional`

                    How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                    - `const BetaWebSearchTool20260318ResponseInclusionFull BetaWebSearchTool20260318ResponseInclusion = "full"`

                    - `const BetaWebSearchTool20260318ResponseInclusionExcluded BetaWebSearchTool20260318ResponseInclusion = "excluded"`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `UserLocation BetaUserLocation Optional`

                    Parameters for the user's location. Used to provide more relevant search results.

                - `type BetaWebFetchTool20260318`

                  - `Type WebFetch20260318`

                  - `Name WebFetch`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `AllowedDomains []string Optional`

                    List of domains to allow fetching from

                  - `BlockedDomains []string Optional`

                    List of domains to block fetching from

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Citations BetaCitationsConfigParamResp Optional`

                    Citations configuration for fetched documents. Citations are disabled by default.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxContentTokens int64 Optional`

                    Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                    minimum: 1

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `ResponseInclusion BetaWebFetchTool20260318ResponseInclusion Optional`

                    How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                    - `const BetaWebFetchTool20260318ResponseInclusionFull BetaWebFetchTool20260318ResponseInclusion = "full"`

                    - `const BetaWebFetchTool20260318ResponseInclusionExcluded BetaWebFetchTool20260318ResponseInclusion = "excluded"`

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                  - `URLSources BetaWebFetchURLSources Optional`

                    Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                  - `UseCache bool Optional`

                    Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                - `type BetaAdvisorTool20260301`

                  - `Type Advisor20260301`

                  - `Model Model`

                    The model that will complete your prompt.

                    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                    - `const ModelClaudeOpus5_6 Model = "claude-opus-5-6"`

                      Powerful intelligence for coding, knowledge work, and long-running agents

                    - `const ModelClaudeSonnet5_6 Model = "claude-sonnet-5-6"`

                      Efficient model for coding and agents

                    - `const ModelClaudeFable5_2 Model = "claude-fable-5-2"`

                      Built for the most ambitious work in coding, enterprise workflows, and the sciences

                    - `const ModelClaudeMythos5_2 Model = "claude-mythos-5-2"`

                      Built for the most demanding cybersecurity and life sciences research, available through verification programs

                    - `const ModelClaudeHaiku5_5 Model = "claude-haiku-5-5"`

                      Fastest model for high-volume, real-time tasks

                    - `const ModelClaudeSonnet5_5 Model = "claude-sonnet-5-5"`

                      Efficient model for coding and agents

                    - `const ModelClaudeFable5_1 Model = "claude-fable-5-1"`

                      Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                    - `const ModelClaudeOpus5_5 Model = "claude-opus-5-5"`

                      Powerful intelligence for coding, knowledge work, and long-running agents

                    - `const ModelClaudeMythos5_1 Model = "claude-mythos-5-1"`

                      Our most capable model for cybersecurity and biology research, available through trusted access programs

                    - `const ModelClaudeSonnet5 Model = "claude-sonnet-5"`

                      Efficient model for coding and agents

                    - `const ModelClaudeFable5 Model = "claude-fable-5"`

                      Next generation of intelligence for the hardest knowledge work and coding problems

                    - `const ModelClaudeMythos5 Model = "claude-mythos-5"`

                      Most capable model for cybersecurity and biology research

                    - `const ModelClaudeOpus5 Model = "claude-opus-5"`

                      Powerful intelligence for long-running agents and coding

                    - `const ModelClaudeOpus4_8 Model = "claude-opus-4-8"`

                      Powerful intelligence for long-running agents and coding

                    - `const ModelClaudeOpus4_7 Model = "claude-opus-4-7"`

                      Powerful intelligence for long-running agents and coding

                    - `const ModelClaudeOpus4_6 Model = "claude-opus-4-6"`

                      Powerful intelligence for long-running agents and coding

                    - `const ModelClaudeSonnet4_6 Model = "claude-sonnet-4-6"`

                      Best combination of speed and intelligence

                    - `const ModelClaudeHaiku4_5 Model = "claude-haiku-4-5"`

                    - `const ModelClaudeHaiku4_5_20251001 Model = "claude-haiku-4-5-20251001"`

                    - `const ModelClaudeOpus4_5 Model = "claude-opus-4-5"`

                      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                      Powerful intelligence for long-running agents and coding

                    - `const ModelClaudeOpus4_5_20251101 Model = "claude-opus-4-5-20251101"`

                      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                      Powerful intelligence for long-running agents and coding

                  - `Name Advisor`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Caching BetaCacheControlEphemeral Optional`

                    Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `MaxTokens int64 Optional`

                    Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                    minimum: 1024

                  - `MaxUses int64 Optional`

                    Maximum number of times the tool can be used in the API request.

                    minimum: 1

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolSearchToolBm25_20251119`

                  - `Type BetaToolSearchToolBm25_20251119Type`

                    - `const BetaToolSearchToolBm25_20251119TypeToolSearchToolBm25_20251119 BetaToolSearchToolBm25_20251119Type = "tool_search_tool_bm25_20251119"`

                    - `const BetaToolSearchToolBm25_20251119TypeToolSearchToolBm25 BetaToolSearchToolBm25_20251119Type = "tool_search_tool_bm25"`

                  - `Name ToolSearchToolBm25`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaToolSearchToolRegex20251119`

                  - `Type BetaToolSearchToolRegex20251119Type`

                    - `const BetaToolSearchToolRegex20251119TypeToolSearchToolRegex20251119 BetaToolSearchToolRegex20251119Type = "tool_search_tool_regex_20251119"`

                    - `const BetaToolSearchToolRegex20251119TypeToolSearchToolRegex BetaToolSearchToolRegex20251119Type = "tool_search_tool_regex"`

                  - `Name ToolSearchToolRegex`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `AllowedCallers []string Optional`

                    - `"direct"`

                    - `"code_execution_20250825"`

                    - `"code_execution_20260120"`

                    - `"code_execution_20260521"`

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `DeferLoading bool Optional`

                    If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                  - `Strict bool Optional`

                    When true, guarantees schema validation on tool names and inputs

                - `type BetaMCPToolset`

                  Configuration for a group of tools from an MCP server.

                  Allows configuring enabled status and defer_loading for all tools
                  from an MCP server, with optional per-tool overrides.

                  - `Type MCPToolset`

                  - `MCPServerName string`

                    Name of the MCP server to configure tools for

                    minLength: 1, maxLength: 255

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `Configs map[string]BetaMCPToolConfig Optional`

                    Configuration overrides for specific tools, keyed by tool name

                    - `DeferLoading bool Optional`

                    - `Enabled bool Optional`

                  - `DefaultConfig BetaMCPToolDefaultConfig Optional`

                    Default configuration applied to all tools from this server

                    - `DeferLoading bool Optional`

                    - `Enabled bool Optional`

                  - `Tools []BetaMCPToolParamResp Optional`

                    The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                    - `InputSchema map[string]any`

                      The tool's input schema as the MCP server lists it, verbatim.

                    - `Name string`

                      The tool's name as the MCP server lists it (not prefixed with the server name).

                      minLength: 1

                    - `Description string Optional`

                      The tool's description as the MCP server lists it.

                - `type BetaWaitTool20261101`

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

                  - `Type Wait20261101`

                  - `Name Wait`

                    Name of the tool.

                    This is how the tool will be called by the model and in `tool_use` blocks.

                  - `CacheControl BetaCacheControlEphemeral Optional`

                    Create a cache control breakpoint at this content block.

                  - `MaxWaitSeconds int64 Optional`

                    The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                    minimum: 1, maximum: 86400

        - `type BetaResponseToolRemovalBlock`

          An entry of a `compaction` block's `tool_changes`: a tool of the
          request's `tools` (or an MCP tool or toolset) that the compacted range
          withdrew. Send it back unchanged.

          - `Type ToolRemoval`

            default: tool_removal

          - `Tool BetaResponseToolRemovalBlockToolUnion`

            A reference to the withdrawn `tools` entry, MCP tool or MCP toolset.

            - `type BetaResponseToolChangeToolReference`

              Reference to a single tool, by the name the model uses to call it, as
              a `compaction` block's `tool_changes` entry reports it: a tool
              declared in `tools` or defined by an earlier `tool_addition` block.
              Send it back unchanged with the block.

            - `type BetaResponseToolChangeMCPToolReference`

              Reference to a single MCP tool, by its server and its name on that
              server, as a `compaction` block's `tool_changes` entry reports it.
              Send it back unchanged with the block.

            - `type BetaResponseToolChangeMCPToolsetReference`

              Reference to every tool in the named MCP server's toolset, as a
              `compaction` block's `tool_changes` entry reports it. Send it back
              unchanged with the block.

    - `type BetaFallbackBlock`

      Marks the point in `content` where one model's output gives way to the next.

      One block appears per hop where a preceding model actually ran this turn and
      declined. A turn where no preceding model ran and declined has no such
      boundary and carries no block — the signal for whether a fallback model
      served the response is the presence of a `fallback_message` entry in
      `usage.iterations`, not this block.

      The block is treated like a server-tool content block for streaming: it
      arrives via the standard `content_block_start` / `content_block_stop`
      pair and carries no deltas.

      - `Type Fallback`

        default: fallback

      - `From BetaFallbackInfo`

        The model whose output ends at this point — the model that declined at this hop. When the declining hop is the requested model, its `model` echoes the top-level `model` string the caller sent (alias or canonical); when the declining hop is a fallback model, its `model` is that model's canonical id.

        - `Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `To BetaFallbackInfo`

        The fallback model producing the content that follows this block. Its `model` is always the canonical id.

      - `Trigger BetaFallbackRefusalTrigger`

        What caused the `from` model to hand over at this hop.

        - `Type Refusal`

          default: refusal

        - `Category BetaFallbackRefusalTriggerCategory`

          The policy category that triggered the `from` model's refusal at this hop. `null` when the refusal doesn't map to a named category. Same vocabulary as `stop_details.category`.

          - `const BetaFallbackRefusalTriggerCategoryCyber BetaFallbackRefusalTriggerCategory = "cyber"`

            The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

          - `const BetaFallbackRefusalTriggerCategoryBio BetaFallbackRefusalTriggerCategory = "bio"`

            The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

          - `const BetaFallbackRefusalTriggerCategoryFrontierLLM BetaFallbackRefusalTriggerCategory = "frontier_llm"`

            The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

          - `const BetaFallbackRefusalTriggerCategoryReasoningExtraction BetaFallbackRefusalTriggerCategory = "reasoning_extraction"`

            The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=go).

          - `const BetaFallbackRefusalTriggerCategoryGeneralHarms BetaFallbackRefusalTriggerCategory = "general_harms"`

            The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

          - `const BetaFallbackRefusalTriggerCategoryCryptanalysis BetaFallbackRefusalTriggerCategory = "cryptanalysis"`

            The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

    - `type BetaMCPToolListingBlock`

      The tool listing the server fetched from an MCP server while producing
      this response. Send the assistant message back unchanged, this block
      included, so later requests use this listing instead of asking the MCP
      server again.

      - `Type MCPToolListing`

        default: mcp_tool_listing

      - `MCPServerName string`

      - `Tools []BetaMCPTool`

        - `InputSchema map[string]any`

        - `Name string`

        - `Description string Optional`

  - `ContextManagement BetaContextManagementResponse`

    Context management response.

    Information about context management strategies applied during the request.

    - `AppliedEdits []BetaContextManagementResponseAppliedEditUnion`

      List of context management edits that were applied.

      - `type BetaClearToolUses20250919EditResponse`

        - `Type ClearToolUses20250919`

          The type of context management edit applied.

          default: clear_tool_uses_20250919

        - `ClearedInputTokens int64`

          Number of input tokens cleared by this edit.

          minimum: 0

        - `ClearedToolUses int64`

          Number of tool uses that were cleared.

          minimum: 0

      - `type BetaClearThinking20251015EditResponse`

        - `Type ClearThinking20251015`

          The type of context management edit applied.

          default: clear_thinking_20251015

        - `ClearedInputTokens int64`

          Number of input tokens cleared by this edit.

          minimum: 0

        - `ClearedThinkingTurns int64`

          Number of thinking turns that were cleared.

          minimum: 0

  - `Diagnostics BetaDiagnostics`

    Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

    - `CacheMissReason BetaCacheMissReasonUnion`

      Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

      - `type BetaCacheMissModelChanged`

        A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type ModelChanged`

          default: model_changed

        - `CacheMissedInputTokens int64`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `type BetaCacheMissSystemChanged`

        A `cache_miss_reason` for a request whose `system` differs from the previous request's.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type SystemChanged`

          default: system_changed

        - `CacheMissedInputTokens int64`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `type BetaCacheMissToolsChanged`

        A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type ToolsChanged`

          default: tools_changed

        - `CacheMissedInputTokens int64`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `type BetaCacheMissMessagesChanged`

        A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type MessagesChanged`

          default: messages_changed

        - `CacheMissedInputTokens int64`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `type BetaCacheMissPreviousMessageNotFound`

        A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

        This doesn't mean that this request changed.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type PreviousMessageNotFound`

          default: previous_message_not_found

      - `type BetaCacheMissUnavailable`

        A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

        This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=go#cache-miss-reason-types) to learn what to change for each reason.

        - `Type Unavailable`

          default: unavailable

  - `Model Model`

    The model that will complete your prompt.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

  - `Role Assistant`

    Conversational role of the generated message.

    This will always be `"assistant"`.

    default: assistant

  - `StopDetails BetaStopDetailsUnion`

    Structured information about why model output stopped.

    This is `null` when the `stop_reason` has no additional detail to report.

    - `type BetaRefusalStopDetails`

      Structured information about a refusal.

      - `Type Refusal`

        default: refusal

      - `Category BetaRefusalStopDetailsCategory`

        The policy category that triggered the refusal.

        `null` when the refusal doesn't map to a named category.

        - `const BetaRefusalStopDetailsCategoryCyber BetaRefusalStopDetailsCategory = "cyber"`

          The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

        - `const BetaRefusalStopDetailsCategoryBio BetaRefusalStopDetailsCategory = "bio"`

          The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

        - `const BetaRefusalStopDetailsCategoryFrontierLLM BetaRefusalStopDetailsCategory = "frontier_llm"`

          The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

        - `const BetaRefusalStopDetailsCategoryReasoningExtraction BetaRefusalStopDetailsCategory = "reasoning_extraction"`

          The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=go).

        - `const BetaRefusalStopDetailsCategoryGeneralHarms BetaRefusalStopDetailsCategory = "general_harms"`

          The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

        - `const BetaRefusalStopDetailsCategoryCryptanalysis BetaRefusalStopDetailsCategory = "cryptanalysis"`

          The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

      - `Explanation string`

        Human-readable explanation of the refusal.

        This text is not guaranteed to be stable. `null` when no explanation is available for the category.

      - `FallbackCreditToken string`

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

      - `FallbackHasPrefillClaim bool`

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

      - `RecommendedModel string`

        The server's suggested retry target for this refusal. Populated when a fallback attempt could not be made (the fallback model's rate limit was exhausted, or it was overloaded); names the fallback model the caller can retry directly. Null otherwise.

      - `Resumption BetaRefusalStopDetailsResumptionUnion`

        Whether another model can take over the turn with a token. `null` when the request does not enable `resumption`. When it is set, `fallback_credit_token` and `fallback_has_prefill_claim` are `null`.

        - `type BetaResumptionAvailableOnOtherModel`

          This refusal has a token for another model.

          - `Type AvailableOnOtherModel`

            default: available_on_other_model

          - `Token string`

            Opaque token that lets another model take over the turn. Send the request again with `model` set to a permitted fallback target of the model that refused, without `fallbacks`, and with `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token. To continue the turn, end `messages` in all of the complete blocks of the turn. To start again, send none of them. The token expires 5 minutes after the refusal.

        - `type BetaResumptionUnavailable`

          This stop has no token.

          - `Type Unavailable`

            default: unavailable

    - `type BetaPauseStopDetails`

      The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.

      - `Type PauseTurn`

        default: pause_turn

      - `Resumption BetaStopDetailsResumptionUnion`

        Whether this stop has a token.

        - `type BetaResumptionAvailable`

          This stop has a token.

          - `Type Available`

            default: available

          - `Token string`

            Opaque token that continues the turn. Send the request again with the response's content at the end of `messages` in an `assistant` message, and `resumption` set to `{"type": "enabled", "token": "..."}`, using this value as the token.

            Store the token and send it back unchanged, within 24 hours. It can be far larger than the rest of the response, and its size and encoding can change.

        - `type BetaResumptionUnavailable`

          This stop has no token.

    - `type BetaMaxTokensStopDetails`

      The response reached `max_tokens`.

      - `Type MaxTokens`

        default: max_tokens

      - `Resumption BetaStopDetailsResumptionUnion`

        Whether this stop has a token.

    - `type BetaServerTimeoutStopDetails`

      The response reached the server timeout.

      - `Type ServerTimeout`

        default: server_timeout

      - `Resumption BetaStopDetailsResumptionUnion`

        Whether this stop has a token.

    - `type BetaEndTurnStopDetails`

      The model reached a natural stopping point.

      - `Type EndTurn`

        default: end_turn

    - `type BetaToolUseStopDetails`

      The model called one or more tools.

      - `Type ToolUse`

        default: tool_use

    - `type BetaStopSequenceStopDetails`

      The model wrote a stop sequence.

      - `Type StopSequence`

        default: stop_sequence

    - `type BetaCompactionStopDetails`

      The server compacted the conversation.

      - `Type Compaction`

        default: compaction

    - `type BetaModelContextWindowExceededStopDetails`

      The turn filled the model's context window.

      - `Type ModelContextWindowExceeded`

        default: model_context_window_exceeded

    - `type BetaSchemaEnforcementFailedStopDetails`

      The model's output didn't match your schema.

      - `Type SchemaEnforcementFailed`

        default: schema_enforcement_failed

  - `StopReason BetaStopReason`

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

    - `const BetaStopReasonEndTurn BetaStopReason = "end_turn"`

    - `const BetaStopReasonMaxTokens BetaStopReason = "max_tokens"`

    - `const BetaStopReasonStopSequence BetaStopReason = "stop_sequence"`

    - `const BetaStopReasonToolUse BetaStopReason = "tool_use"`

    - `const BetaStopReasonPauseTurn BetaStopReason = "pause_turn"`

    - `const BetaStopReasonServerTimeout BetaStopReason = "server_timeout"`

    - `const BetaStopReasonCompaction BetaStopReason = "compaction"`

    - `const BetaStopReasonRefusal BetaStopReason = "refusal"`

    - `const BetaStopReasonModelContextWindowExceeded BetaStopReason = "model_context_window_exceeded"`

    - `const BetaStopReasonSchemaEnforcementFailed BetaStopReason = "schema_enforcement_failed"`

  - `StopSequence string`

    Which custom stop sequence was generated, if any.

    This value will be a non-null string if one of your custom stop sequences was generated.

  - `Usage BetaUsage`

    Billing and rate-limit usage.

    Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

    Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

    For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

    Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

    - `CacheCreation BetaCacheCreation`

      Breakdown of cached tokens by TTL

      - `Ephemeral1hInputTokens int64`

        The number of input tokens used to create the 1 hour cache entry.

        default: 0, minimum: 0

      - `Ephemeral5mInputTokens int64`

        The number of input tokens used to create the 5 minute cache entry.

        default: 0, minimum: 0

    - `CacheCreationInputTokens int64`

      The number of input tokens used to create the cache entry.

      minimum: 0

    - `CacheReadInputTokens int64`

      The number of input tokens read from the cache.

      minimum: 0

    - `FallbackCredit BetaFallbackCreditUsage`

      Outcome of the `fallback_credit_token` presented on this request.

      Present on every response to a non-batch request that carried a
      `fallback_credit_token`, in either redemption mode; absent otherwise (batch
      items accept and ignore the token and carry no outcome object).

      - `Status BetaFallbackCreditUsageStatusUnion`

        Whether the fallback-credit reprice was applied to this response's billing.

        A union discriminated on `type`. `redeemed`: the retry is billed as if
        the conversation had been on the retry model all along — including when the
        resulting shift is zero because there was nothing to move. `not_applied`:
        no reprice was applied; the arm's `reason` says why.

        - `type BetaFallbackCreditRedeemed`

          The reprice was applied: the retry is billed as if the conversation
          had been on the retry model all along.

          - `Type Redeemed`

            default: redeemed

        - `type BetaFallbackCreditNotApplied`

          No reprice was applied; `reason` says why.

          - `Type NotApplied`

            default: not_applied

          - `Reason BetaFallbackCreditNotAppliedReason`

            Why the reprice was not applied.

            A closed enum; additions to the redemption-check vocabulary arrive as
            deliberate schema updates.

            - `const BetaFallbackCreditNotAppliedReasonBodyMismatch BetaFallbackCreditNotAppliedReason = "body_mismatch"`

            - `const BetaFallbackCreditNotAppliedReasonContinuationExcluded BetaFallbackCreditNotAppliedReason = "continuation_excluded"`

            - `const BetaFallbackCreditNotAppliedReasonContinuationOnly BetaFallbackCreditNotAppliedReason = "continuation_only"`

            - `const BetaFallbackCreditNotAppliedReasonExpired BetaFallbackCreditNotAppliedReason = "expired"`

            - `const BetaFallbackCreditNotAppliedReasonInvalidTargetModel BetaFallbackCreditNotAppliedReason = "invalid_target_model"`

            - `const BetaFallbackCreditNotAppliedReasonNotEnabled BetaFallbackCreditNotAppliedReason = "not_enabled"`

            - `const BetaFallbackCreditNotAppliedReasonRepriceUnavailable BetaFallbackCreditNotAppliedReason = "reprice_unavailable"`

            - `const BetaFallbackCreditNotAppliedReasonTemporarilyUnavailable BetaFallbackCreditNotAppliedReason = "temporarily_unavailable"`

            - `const BetaFallbackCreditNotAppliedReasonVariantFieldsPresent BetaFallbackCreditNotAppliedReason = "variant_fields_present"`

            - `const BetaFallbackCreditNotAppliedReasonWrongOrganization BetaFallbackCreditNotAppliedReason = "wrong_organization"`

            - `const BetaFallbackCreditNotAppliedReasonWrongPlatform BetaFallbackCreditNotAppliedReason = "wrong_platform"`

            - `const BetaFallbackCreditNotAppliedReasonWrongWorkspace BetaFallbackCreditNotAppliedReason = "wrong_workspace"`

          - `RemoveToRedeem []string Optional`

            Request fields to remove before retrying, so the retry can redeem this
            token.

            Present exactly when `reason` is `variant_fields_present` — never null,
            never an empty array; absent otherwise. Fields are named only from your own request, and only after
            the sealed variant hash matched. A served best-effort retry has already
            been billed at normal price; nothing redeems retroactively, but a corrected
            re-send inside the token's five-minute window can still redeem.

    - `InferenceGeo string`

      The geographic region where inference was performed for this request.

    - `InputTokens int64`

      The number of input tokens which were used.

      minimum: 0

    - `Iterations BetaIterationsUsage`

      Per-iteration token usage breakdown.

      Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

      - Calculate the context window size from the last `message` entry
      - Understand token accumulation across server-side tool use loops

      A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

      - `type BetaMessageIterationUsage`

        Token usage for a sampling iteration.

        - `Type Message`

          Usage for a sampling iteration

          default: message

        - `CacheCreation BetaCacheCreation`

          Breakdown of cached tokens by TTL

        - `CacheCreationInputTokens int64`

          The number of input tokens used to create the cache entry.

          default: 0, minimum: 0

        - `CacheReadInputTokens int64`

          The number of input tokens read from the cache.

          default: 0, minimum: 0

        - `InputTokens int64`

          The number of input tokens which were used.

          minimum: 0

        - `Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `OutputTokens int64`

          The number of output tokens which were used.

          minimum: 0

      - `type BetaCompactionIterationUsage`

        Token usage for a compaction iteration.

        - `Type Compaction`

          Usage for a compaction iteration

          default: compaction

        - `CacheCreation BetaCacheCreation`

          Breakdown of cached tokens by TTL

        - `CacheCreationInputTokens int64`

          The number of input tokens used to create the cache entry.

          default: 0, minimum: 0

        - `CacheReadInputTokens int64`

          The number of input tokens read from the cache.

          default: 0, minimum: 0

        - `InputTokens int64`

          The number of input tokens which were used.

          minimum: 0

        - `OutputTokens int64`

          The number of output tokens which were used.

          minimum: 0

      - `type BetaAdvisorMessageIterationUsage`

        Token usage for an advisor sub-inference iteration.

        - `Type AdvisorMessage`

          Usage for an advisor sub-inference iteration

          default: advisor_message

        - `CacheCreation BetaCacheCreation`

          Breakdown of cached tokens by TTL

        - `CacheCreationInputTokens int64`

          The number of input tokens used to create the cache entry.

          default: 0, minimum: 0

        - `CacheReadInputTokens int64`

          The number of input tokens read from the cache.

          default: 0, minimum: 0

        - `InputTokens int64`

          The number of input tokens which were used.

          minimum: 0

        - `Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `OutputTokens int64`

          The number of output tokens which were used.

          minimum: 0

      - `type BetaFallbackMessageIterationUsage`

        Token usage for the fallback-model attempt of a server-side fallback request.

        The terminal entry of a fallback-served turn: when a fallback hop's
        output is the returned message, the entry for the iteration that
        completed it carries this type in place of `message`. A declined hop
        and the serving hop's earlier tool-loop iterations produce `message`
        entries. Whether a fallback model served the response is signalled by
        the presence of this entry in `usage.iterations`.

        - `Type FallbackMessage`

          Usage for the fallback-model attempt that served the response

          default: fallback_message

        - `CacheCreation BetaCacheCreation`

          Breakdown of cached tokens by TTL

        - `CacheCreationInputTokens int64`

          The number of input tokens used to create the cache entry.

          default: 0, minimum: 0

        - `CacheReadInputTokens int64`

          The number of input tokens read from the cache.

          default: 0, minimum: 0

        - `InputTokens int64`

          The number of input tokens which were used.

          minimum: 0

        - `Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `OutputTokens int64`

          The number of output tokens which were used.

          minimum: 0

    - `OutputTokens int64`

      The number of output tokens which were used.

      minimum: 0

    - `OutputTokensDetails BetaOutputTokensDetails`

      Breakdown of output tokens by category.

      `output_tokens` remains the inclusive, authoritative total used for billing.
      This object provides a read-only decomposition for observability — for example,
      how many of the billed output tokens were spent on internal reasoning that may
      have been summarized before being returned to you.

      - `ThinkingTokens int64`

        Number of output tokens the model generated as internal reasoning, including
        the thinking-block delimiter tokens.

        Reflects the raw reasoning the model produced, not the (possibly shorter)
        summarized thinking text returned in the response body. It may differ from the model's exact
        generation count by a small number of tokens. Always ≤ `output_tokens`;
        `output_tokens - thinking_tokens` approximates the non-reasoning output.

        default: 0, minimum: 0

    - `ServerToolUse BetaServerToolUsage`

      The number of server tool requests.

      - `WebFetchRequests int64`

        The number of web fetch tool requests.

        default: 0, minimum: 0

      - `WebSearchRequests int64`

        The number of web search tool requests.

        default: 0, minimum: 0

    - `ServiceTier BetaUsageServiceTier`

      If the request used the priority, standard, or batch tier.

      - `const BetaUsageServiceTierStandard BetaUsageServiceTier = "standard"`

      - `const BetaUsageServiceTierPriority BetaUsageServiceTier = "priority"`

      - `const BetaUsageServiceTierBatch BetaUsageServiceTier = "batch"`

    - `Speed BetaUsageSpeed`

      The inference speed mode used for this request.

      - `const BetaUsageSpeedStandard BetaUsageSpeed = "standard"`

      - `const BetaUsageSpeedFast BetaUsageSpeed = "fast"`

  - `IncompleteContent []BetaIncompleteContentBlockUnion Optional`

    The block that was left out of `content` because the response stopped before the block finished. `[]` when no block was left out or the block is not shown, and in `message_start`: a streaming client builds the list from the block that closes with `incomplete: true`. Do not send an item back in a request.

    - `type BetaIncompleteTextBlock`

      - `Type IncompleteText`

        default: incomplete_text

      - `Citations []BetaTextCitationUnion`

        - `type BetaCitationCharLocation`

        - `type BetaCitationPageLocation`

        - `type BetaCitationContentBlockLocation`

        - `type BetaCitationsWebSearchResultLocation`

        - `type BetaCitationSearchResultLocation`

      - `Text string`

    - `type BetaIncompleteThinkingBlock`

      - `Type IncompleteThinking`

        default: incomplete_thinking

      - `Thinking string`

    - `type BetaIncompleteToolUseBlock`

      - `Type IncompleteToolUse`

        default: incomplete_tool_use

      - `Name string`

      - `PartialJSON string`

        The input so far. It can be empty, and it can be invalid JSON.

      - `ToolUseID string`

      - `ToolsetName string`

      - `Caller BetaToolUseCallerUnion Optional`

        Which party invoked the tool call: the model directly, or a server tool on its behalf.

        - `type BetaDirectCaller`

          Tool invocation directly from the model.

        - `type BetaServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `type BetaServerToolCaller20260120`

    - `type BetaIncompleteServerToolUseBlock`

      - `Type IncompleteServerToolUse`

        default: incomplete_server_tool_use

      - `Name string`

      - `PartialJSON string`

        The input so far. It can be empty, and it can be invalid JSON.

      - `ToolUseID string`

      - `Caller BetaToolUseCallerUnion Optional`

        Which party invoked the tool call: the model directly, or a server tool on its behalf.

    - `type BetaIncompleteMCPToolUseBlock`

      - `Type IncompleteMCPToolUse`

        default: incomplete_mcp_tool_use

      - `Name string`

      - `PartialJSON string`

        The input so far. It can be empty, and it can be invalid JSON.

      - `ServerName string`

      - `ToolUseID string`

  - `InputTransformations []BetaInputTransformationUnion Optional`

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

    - `type BetaThinkingDroppedInputTransformation`

      - `Type ThinkingDropped`

        Always `thinking_dropped` for this entry type.

        default: thinking_dropped

      - `Path string`

        Where the removed block was in your request, as `messages.{i}.content.{j}`:
        `i` indexes the `messages` array you sent and `j` that message's `content`
        array — the same form error messages use.

      - `Reason BetaThinkingDroppedInputTransformationReason`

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

        - `const BetaThinkingDroppedInputTransformationReasonModelBindingMismatch BetaThinkingDroppedInputTransformationReason = "model_binding_mismatch"`

        - `const BetaThinkingDroppedInputTransformationReasonPrefixBindingMismatch BetaThinkingDroppedInputTransformationReason = "prefix_binding_mismatch"`

        - `const BetaThinkingDroppedInputTransformationReasonOrganizationBindingMismatch BetaThinkingDroppedInputTransformationReason = "organization_binding_mismatch"`

        - `const BetaThinkingDroppedInputTransformationReasonEndUserBindingMismatch BetaThinkingDroppedInputTransformationReason = "end_user_binding_mismatch"`

    - `type BetaThinkingMismatchAllowedInputTransformation`

      - `Type ThinkingMismatchAllowed`

        Always `thinking_mismatch_allowed` for this entry type.

        default: thinking_mismatch_allowed

      - `Path string`

        Where the block is in your request, as `messages.{i}.content.{j}`:
        `i` indexes the `messages` array you sent and `j` that message's `content`
        array — the same form error messages use.

      - `Reason BetaThinkingMismatchAllowedInputTransformationReason`

        Which binding check the block failed; the block was shown to the model all
        the same. Always `prefix_binding_mismatch` today — the conversation before
        the block differs from the conversation it was created in, or the block
        carries no record of one on a model that requires it. Were the check
        enforced for this request, the block would have been removed or the request
        rejected (`thinking.block_binding.prefix_mismatch_behavior`). A removal also
        takes the rest of that turn's consecutive thinking blocks, whereas here each
        block is checked on its own, so `thinking_mismatch_allowed` entries are a
        lower bound on what enforcement would remove.

        - `const BetaThinkingMismatchAllowedInputTransformationReasonModelBindingMismatch BetaThinkingMismatchAllowedInputTransformationReason = "model_binding_mismatch"`

        - `const BetaThinkingMismatchAllowedInputTransformationReasonPrefixBindingMismatch BetaThinkingMismatchAllowedInputTransformationReason = "prefix_binding_mismatch"`

        - `const BetaThinkingMismatchAllowedInputTransformationReasonOrganizationBindingMismatch BetaThinkingMismatchAllowedInputTransformationReason = "organization_binding_mismatch"`

        - `const BetaThinkingMismatchAllowedInputTransformationReasonEndUserBindingMismatch BetaThinkingMismatchAllowedInputTransformationReason = "end_user_binding_mismatch"`

- `type BetaRawMessageStreamEventUnion interface{…}`

  - `type BetaRawMessageStartEvent`

    - `Type MessageStart`

      default: message_start

    - `Message BetaMessage`

  - `type BetaRawMessageDeltaEvent`

    - `Type MessageDelta`

      default: message_delta

    - `ContextManagement BetaContextManagementResponse`

      Information about context management strategies applied during the request

    - `Delta BetaRawMessageDeltaEventDelta`

      - `Container BetaContainer`

        Information about the container used in this request.

        This will be non-null if a container tool (e.g. code execution) was used.

      - `StopDetails BetaStopDetailsUnion`

        Structured information about why model output stopped.

        This is `null` when the `stop_reason` has no additional detail to report.

      - `StopReason BetaStopReason`

      - `StopSequence string`

    - `Usage BetaMessageDeltaUsage`

      Billing and rate-limit usage.

      Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

      Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

      For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

      Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

      - `CacheCreationInputTokens int64`

        The cumulative number of input tokens used to create the cache entry.

        minimum: 0

      - `CacheReadInputTokens int64`

        The cumulative number of input tokens read from the cache.

        minimum: 0

      - `FallbackCredit BetaFallbackCreditUsage`

        Outcome of the `fallback_credit_token` presented on this request.

        Present on every response to a non-batch request that carried a
        `fallback_credit_token`, in either redemption mode; absent otherwise (batch
        items accept and ignore the token and carry no outcome object).

      - `InputTokens int64`

        The cumulative number of input tokens which were used.

        minimum: 0

      - `Iterations BetaIterationsUsage`

        Per-iteration token usage breakdown.

        Each entry represents one sampling iteration, with its own input/output token counts and cache statistics, discriminated by `type`. For `message` entries (model sampling iterations, such as the turns of a server-side tool use loop), this allows you to:

        - Calculate the context window size from the last `message` entry
        - Understand token accumulation across server-side tool use loops

        A `compaction` entry reports the token usage of the compaction operation itself — the server-side request that summarizes the context being closed — NOT the size of the context that was compacted away, and its token counts can be much smaller than that closed context (for example, a compaction that closes a ~200k-token context can report only a few thousand tokens). Do not derive the context window size from a `compaction` entry, even when it is the last entry. A `compaction` entry's tokens are not included in the top-level `usage` fields. When an input-token trigger is in effect (the default — 150,000 tokens unless configured otherwise), each `compaction` entry closes a context that had reached at least that threshold, though the context can exceed it by the final iteration's output and tool results.

      - `OutputTokens int64`

        The cumulative number of output tokens which were used.

      - `OutputTokensDetails BetaOutputTokensDetails`

        Breakdown of output tokens by category.

        `output_tokens` remains the inclusive, authoritative total used for billing.
        This object provides a read-only decomposition for observability — for example,
        how many of the billed output tokens were spent on internal reasoning that may
        have been summarized before being returned to you.

      - `ServerToolUse BetaServerToolUsage`

        The number of server tool requests.

    - `InputTransformations []BetaInputTransformationUnion Optional`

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

      - `type BetaThinkingDroppedInputTransformation`

      - `type BetaThinkingMismatchAllowedInputTransformation`

  - `type BetaRawMessageStopEvent`

    - `Type MessageStop`

      default: message_stop

  - `type BetaRawContentBlockStartEvent`

    - `Type ContentBlockStart`

      default: content_block_start

    - `ContentBlock BetaRawContentBlockStartEventContentBlockUnion`

      - `type BetaTextBlock`

      - `type BetaThinkingBlock`

      - `type BetaRedactedThinkingBlock`

      - `type BetaToolUseBlock`

      - `type BetaServerToolUseBlock`

      - `type BetaWebSearchToolResultBlock`

      - `type BetaWebFetchToolResultBlock`

      - `type BetaAdvisorToolResultBlock`

      - `type BetaCodeExecutionToolResultBlock`

      - `type BetaBashCodeExecutionToolResultBlock`

      - `type BetaTextEditorCodeExecutionToolResultBlock`

      - `type BetaToolSearchToolResultBlock`

      - `type BetaMCPToolUseBlock`

      - `type BetaMCPToolResultBlock`

      - `type BetaContainerUploadBlock`

        Response model for a file uploaded to the container.

      - `type BetaCompactionBlock`

        A summary that stands in for the messages it summarizes.

        A block that carries a `signature` (the compact-2026-09-04 beta) never has
        null content. A block without a `signature` has null content when no
        summary was produced. A block with null content can be sent back as
        returned, and the server ignores it.

      - `type BetaFallbackBlock`

        Marks the point in `content` where one model's output gives way to the next.

        One block appears per hop where a preceding model actually ran this turn and
        declined. A turn where no preceding model ran and declined has no such
        boundary and carries no block — the signal for whether a fallback model
        served the response is the presence of a `fallback_message` entry in
        `usage.iterations`, not this block.

        The block is treated like a server-tool content block for streaming: it
        arrives via the standard `content_block_start` / `content_block_stop`
        pair and carries no deltas.

      - `type BetaMCPToolListingBlock`

        The tool listing the server fetched from an MCP server while producing
        this response. Send the assistant message back unchanged, this block
        included, so later requests use this listing instead of asking the MCP
        server again.

    - `Index int64`

  - `type BetaRawContentBlockDeltaEvent`

    - `Type ContentBlockDelta`

      default: content_block_delta

    - `Delta BetaRawContentBlockDeltaUnion`

      - `type BetaTextDelta`

        - `Type TextDelta`

          default: text_delta

        - `Text string`

      - `type BetaInputJSONDelta`

        - `Type InputJSONDelta`

          default: input_json_delta

        - `PartialJSON string`

      - `type BetaCitationsDelta`

        - `Type CitationsDelta`

          default: citations_delta

        - `Citation BetaCitationsDeltaCitationUnion`

          - `type BetaCitationCharLocation`

          - `type BetaCitationPageLocation`

          - `type BetaCitationContentBlockLocation`

          - `type BetaCitationsWebSearchResultLocation`

          - `type BetaCitationSearchResultLocation`

      - `type BetaThinkingDelta`

        - `Type ThinkingDelta`

          default: thinking_delta

        - `EstimatedTokens int64`

          Estimated number of thinking tokens generated since the previous count in this response. Sum the values across the response's `thinking_delta` events for a progress indicator. Present whenever the `thinking-token-count-2026-05-13` beta is set; `null` unless thinking text is being withheld (for example, when `thinking.display` is `"omitted"`) and a count is due. Each count is a non-negative multiple of a fixed quantum and the cadence is rate-limited, so this is a deliberately lossy display hint, not a billable count; `usage.output_tokens` remains authoritative.

        - `Thinking string`

          The incremental `thinking` text for this content block. Concatenate the `thinking` values of successive `thinking_delta` events to assemble the block's full `thinking` value.

      - `type BetaSignatureDelta`

        - `Type SignatureDelta`

          default: signature_delta

        - `Signature string`

          The `signature` for this thinking block: an opaque value used to verify that the block was generated by Claude when it is passed back to the API. Delivered in a `signature_delta` event just before the block's `content_block_stop` event.

      - `type BetaCompactionContentBlockDelta`

        - `Type CompactionDelta`

          default: compaction_delta

        - `Content string`

        - `EncryptedContent string`

          Opaque metadata from prior compaction, to be round-tripped verbatim

    - `Index int64`

    - `Replayed bool Optional`

      `true` when the response that returned the token already showed this output.

  - `type BetaRawContentBlockStopEvent`

    - `Type ContentBlockStop`

      default: content_block_stop

    - `Index int64`

    - `Incomplete bool Optional`

      `true` when the block is left out of `content`, because the response stopped or a fallback model took over before the block was complete. A `fallback` block that follows has the same `index`. Do not run an incomplete `tool_use` block, or parse the input of an incomplete `tool_use`, `server_tool_use` or `mcp_tool_use` block. `false` when the block is in `content`.

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=go).

On a streaming call, the errors listed below apply when the API rejects the request before the stream starts. An error partway through the stream can arrive as a more general error type. To identify it, use its error code, if it has one, not its type.

- `ErrorCodeAccessTransparencyNotApproved` (HTTP status 400, error code `access_transparency_not_approved`)

  Access Transparency applies to this request, and Anthropic has not approved Access Transparency for the request's user profile or, if there is none, for the organization. Use an approved user profile, use a workspace without Access Transparency if your organization has one, or contact Anthropic support.

- `ErrorCodeAvailableToolsLimitExceeded` (HTTP status 400, error code `available_tools_limit_exceeded`)

  The tools available after a message exceed a limit on their number or their size.

- `ErrorCodeClaudeCodeKeyCreatorNotMember` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `ErrorCodeClaudeCodeVersionTooOld` (HTTP status 400, error code `claude_code_version_too_old`)

  The request comes from a Claude Code version older than the minimum that the requested model or the organization requires. Update Claude Code, then retry.

- `ErrorCodeCMEKKeyDisabled` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `ErrorCodeCMEKKeyNetworkBlocked` (HTTP status 400, error code `cmek_key_network_blocked`)

  The key management service's network access controls blocked the request to the workspace's customer-managed encryption key. The key itself may be healthy.

- `ErrorCodeCMEKNotApproved` (HTTP status 400, error code `cmek_not_approved`)

  Anthropic has not approved customer-managed encryption keys for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `ErrorCodeCompactionBlockAmbiguous` (HTTP status 400, error code `compaction_block_ambiguous`)

  `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.

- `ErrorCodeCompactionBlockMisplaced` (HTTP status 400, error code `compaction_block_misplaced`)

  The `compaction` block is not the first block of the conversation, or is in a `system` message.

- `ErrorCodeCompactionContentMismatch` (HTTP status 400, error code `compaction_content_mismatch`)

  The `compaction` block's `content` differs from the text its `signature` recorded.

- `ErrorCodeCompactionIncompleteTurn` (HTTP status 400, error code `compaction_incomplete_turn`)

  The compaction request ends on an `assistant` turn that is not finished.

- `ErrorCodeCompactionNothingToSummarize` (HTTP status 400, error code `compaction_nothing_to_summarize`)

  `messages` holds no `user` or `assistant` content to summarize or adopt.

- `ErrorCodeCompactionSignatureInvalid` (HTTP status 400, error code `compaction_signature_invalid`)

  The `compaction` block's `signature` does not verify.

- `ErrorCodeCompactionTooManyToolReferences` (HTTP status 400, error code `compaction_too_many_tool_references`)

  The conversation references more distinct tools than a `compaction` block can record.

- `ErrorCodeCompactionToolChangesMismatch` (HTTP status 400, error code `compaction_tool_changes_mismatch`)

  The `compaction` block's `tool_changes` differs from what was returned with the block.

- `ErrorCodeHumanReviewExemptionNotApproved` (HTTP status 400, error code `human_review_exemption_not_approved`)

  Human review is off for this request, and Anthropic has not approved that for the user profile the request names or, if none is named or attached to the workspace, for the organization. Name an approved user profile, use a workspace with human review on, or contact Anthropic support.

- `ErrorCodeImageDimensionsTooLarge` (HTTP status 400, error code `image_dimensions_too_large`)

  The longest side of one or more images in the request exceeds the image size limit. Scale each image in `paths` so that neither side exceeds `max_side_length_pixels`, or remove it, then retry.

- `ErrorCodeInferenceGeoRequired` (HTTP status 400, error code `inference_geo_required`)

  The request sets no `inference_geo`, and its workspace has no default inference geo that the request can use. Set `inference_geo` on the request, or set the workspace's default.

- `ErrorCodeBetaMCPServerNameInvalid` (HTTP status 400, error code `mcp_server_name_invalid`)

  The model does not accept the name of an MCP server that the request names, in `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the request names it, then retry.

- `ErrorCodeMediaDownloadFailed` (HTTP status 400, error code `media_download_failed`)

  One or more images or documents in the request could not be downloaded from their URLs, and trying again is not expected to help. Fix the URL of each block in `paths`, send its content another way, or remove it, then retry.

- `ErrorCodeMediaProcessingFailed` (HTTP status 400, error code `media_processing_failed`)

  The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.

- `ErrorCodeOrganizationOnHold` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `ErrorCodeOrganizationURLFetchDisabled` (HTTP status 400, error code `organization_url_fetch_disabled`)

  Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.

- `ErrorCodeRequestBodyEncodingInvalid` (HTTP status 400, error code `request_body_encoding_invalid`)

  The request body is not valid for its `Content-Encoding`.

- `ErrorCodeRequestBodyEncodingUnsupported` (HTTP status 400, error code `request_body_encoding_unsupported`)

  The request's `Content-Encoding` is not supported.

- `ErrorCodeRequestJSONValuesLimitExceeded` (HTTP status 400, error code `request_json_values_limit_exceeded`)

  The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.

- `ErrorCodeBetaResumptionRequestChanged` (HTTP status 400, error code `resumption_request_changed`)

  The request differs from the paused request in a field that it must keep, or the blocks you appended are not the complete blocks returned before the pause. The message names the first field that differs. Send the same value, or the complete blocks.

- `ErrorCodeBetaResumptionTokenInvalid` (HTTP status 400, error code `resumption_token_invalid`)

  `resumption.token` is malformed or was not issued by Anthropic. Send the token from the paused response, unchanged.

- `ErrorCodeBetaResumptionTokenRequired` (HTTP status 400, error code `resumption_token_required`)

  With `resumption` enabled, only a token can continue this response. Send the token from the paused response. If it has no token, start a new turn or disable `resumption`.

- `ErrorCodeBetaResumptionTokenUnusable` (HTTP status 400, error code `resumption_token_unusable`)

  The request could not continue from `resumption.token`. To start a new turn, remove the token and the blocks you appended, or on a Thread, create a new Thread.

- `ErrorCodeStorageNotApproved` (HTTP status 400, error code `storage_not_approved`)

  Anthropic has not approved keeping data in a customer-owned storage bucket for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `ErrorCodeThreadAlreadyContinued` (HTTP status 400, error code `thread_already_continued`)

  The response that `previous_message_id` names has already been continued, and each response can be continued only once. Continue from the Thread's most recent response `id`.

- `ErrorCodeThreadContinueInFlight` (HTTP status 400, error code `thread_continue_in_flight`)

  Another request is still continuing from the same `previous_message_id`. Wait for it to complete and continue from its response `id`, or replay the full conversation with `thread: {"type": "create"}`.

- `ErrorCodeThreadFingerprintMismatch` (HTTP status 400, error code `thread_fingerprint_mismatch`)

  A field that must stay the same across a Thread's turns differs from the value stored with the Thread; the message names each such field. Send the stored values, or replay the full conversation with `thread: {"type": "create"}` to change them.

- `ErrorCodeThreadUnsupportedRequest` (HTTP status 400, error code `thread_unsupported_request`)

  The request combines `thread` with a request field or an organization setting that Threads do not support; `unsupported`, when present, names it. Send the full conversation without `thread`, or change that field.

- `ErrorCodeToolNameConflict` (HTTP status 400, error code `tool_name_conflict`)

  A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.

- `ErrorCodeToolReferenceUnresolved` (HTTP status 400, error code `tool_reference_unresolved`)

  A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.

- `ErrorCodeUserProfileRequired` (HTTP status 400, error code `user_profile_required`)

  The request sets `billing_policy.bill_to` to `"user_profile"` but names no user profile. Name the profile to bill in the `anthropic-user-profile-id` header.

- `ErrorCodeLinkedOrganizationBillingUnavailable` (HTTP status 402, error code `linked_organization_billing_unavailable`)

  Anthropic cannot currently bill the organization linked to the request's user profile, for a reason that lies with that organization's own account. The response does not say what the reason is.

- `ErrorCodeLinkedOrganizationSpendLimitReached` (HTTP status 402, error code `linked_organization_spend_limit_reached`)

  The organization linked to the request's user profile has reached a spend limit that it set, or lacks credit for the request. The response does not say which applies.

- `ErrorCodeLinkedBillingRequired` (HTTP status 403, error code `linked_billing_required`)

  The organization can only send requests that are billed to a customer through Linked billing. This request doesn't bill a user profile, or it bills one that's linked to the organization itself. Set `billing_policy.bill_to` to `"user_profile"` and name the customer's user profile in the `anthropic-user-profile-id` header.

- `ErrorCodeBetaOrganizationMCPServersDisabled` (HTTP status 403, error code `organization_mcp_servers_disabled`)

  An admin of the organization has turned off MCP servers in the Console, so the request cannot use `mcp_servers`.

- `ErrorCodeOrganizationMediaURLsDisabled` (HTTP status 403, error code `organization_media_urls_disabled`)

  An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.

- `ErrorCodeUserProfileBillingNotAuthorized` (HTTP status 403, error code `user_profile_billing_not_authorized`)

  The customer that the request's user profile represents has not authorized the caller to bill them, or the authorization that the request's credential uses has ended. The response does not say which applies.

- `ErrorCodeUserProfileNotBillable` (HTTP status 403, error code `user_profile_not_billable`)

  The request's user profile cannot be billed. The response gives no more specific error code and does not say what the reason is.

- `ErrorCodeThreadNotFound` (HTTP status 404, error code `thread_not_found`)

  No usable Thread state was found for `previous_message_id`. Replay the full conversation with `thread: {"type": "create"}` to start a new Thread.

- `ErrorCodeSkillReadBlockedUndecryptable` (HTTP status 409, error code `skill_read_blocked_undecryptable`)

  A custom skill the request names is stored under an encryption key state the workspace cannot currently decrypt.

- `ErrorCodeRequestBodyTooLargeAfterDecoding` (HTTP status 413, error code `request_body_too_large_after_decoding`)

  The compressed request body exceeds the request size limit once decoded.

- `ErrorCodeContractSpendLimitReached` (HTTP status 429, error code `contract_spend_limit_reached`)

  The organization has reached the spend limit of its contract.

- `ErrorCodeEnforcedSpendLimitReached` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

- `ErrorCodeRampLimitExceeded` (HTTP status 429, error code `ramp_limit_exceeded`)

  The request would exceed a ramp limit, which caps how fast usage can grow. Retry after the time in the `retry-after` header.

- `ErrorCodeSchemaCompilationRateLimitExceeded` (HTTP status 429, error code `schema_compilation_rate_limit_exceeded`)

  The request's JSON schemas can't be compiled now, usually because the organization reached its schema compilation limit. Retry after the time in the `retry-after` header.

- `ErrorCodeAuthorizationCheckInconclusive` (HTTP status 503, error code `authorization_check_inconclusive`)

  A required authorization check could not be completed for this request, and retrying will not help. Contact Anthropic support.

- `ErrorCodeAuthorizationCheckUnavailable` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

- `ErrorCodeCMEKKeyUnreachable` (HTTP status 503, error code `cmek_key_unreachable`)

  The workspace's customer-managed encryption key could not be reached. Retry the request; if this continues, check that the key is available in your key management service, or contact Anthropic support.

- `ErrorCodeStorageNotReady` (HTTP status 503, error code `storage_not_ready`)

  This workspace's storage isn't ready. Try again in a minute. If it still isn't ready after 10 minutes, check its status under Storage destinations in the Claude Console, then contact your Anthropic account team.

- `ErrorCodeCompactionUnavailable` (HTTP status 529, error code `compaction_unavailable`)

  The compaction could not be completed for a transient server reason. Retry the request.

- `ErrorCodeBetaResumptionTokenCheckUnavailable` (HTTP status 529, error code `resumption_token_check_unavailable`)

  The server cannot check `resumption.token`, for a temporary reason. The token stays usable. Send the same request again.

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
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```

### Response (200)

```json
{
  "id": "msg_013Zva2CMHLNnXjNJJKqJ2EF",
  "container": {
    "id": "container_011CpZohnwH4vuy7gazohgSP",
    "expires_at": "2019-12-27T18:11:19.117Z",
    "skills": [
      {
        "skill_id": "pdf",
        "type": "anthropic",
        "version": "latest"
      }
    ]
  },
  "content": [
    {
      "citations": null,
      "text": "Hi! My name is Claude.",
      "type": "text"
    }
  ],
  "context_management": {
    "applied_edits": [
      {
        "cleared_input_tokens": 0,
        "cleared_tool_uses": 0,
        "type": "clear_tool_uses_20250919"
      }
    ]
  },
  "diagnostics": null,
  "model": "claude-opus-5-5",
  "role": "assistant",
  "stop_details": null,
  "stop_reason": "end_turn",
  "stop_sequence": null,
  "type": "message",
  "usage": {
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_creation_input_tokens": 2051,
    "cache_read_input_tokens": 2051,
    "fallback_credit": {
      "status": {
        "type": "redeemed"
      }
    },
    "inference_geo": "global",
    "input_tokens": 2095,
    "iterations": [
      {
        "cache_creation": {
          "ephemeral_1h_input_tokens": 0,
          "ephemeral_5m_input_tokens": 0
        },
        "cache_creation_input_tokens": 0,
        "cache_read_input_tokens": 0,
        "input_tokens": 0,
        "model": "claude-opus-5-6",
        "output_tokens": 0,
        "type": "message"
      }
    ],
    "output_tokens": 503,
    "output_tokens_details": {
      "thinking_tokens": 0
    },
    "server_tool_use": {
      "web_fetch_requests": 2,
      "web_search_requests": 0
    },
    "service_tier": "standard",
    "speed": "standard"
  },
  "incomplete_content": [
    {
      "citations": [
        {
          "cited_text": "The grass is green. The sky is blue.",
          "document_index": 0,
          "document_title": "My Document",
          "end_char_index": 36,
          "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
          "start_char_index": 0,
          "type": "char_location"
        }
      ],
      "text": "text",
      "type": "incomplete_text"
    }
  ],
  "input_transformations": []
}
```

## Example (Amazon Bedrock)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/bedrock"
)

func main() {
	client, err := bedrock.NewMantleClient(context.TODO(), bedrock.MantleClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.Model("anthropic.claude-opus-5-5"),
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```

## Example (Claude Platform on AWS)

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
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```

## Example (Google Cloud, Anthropic managed)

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
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```

## Example (Microsoft Foundry)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/foundry"
)

func main() {
	client, err := foundry.NewClient(foundry.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```

## Example (Google Cloud, Google managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/vertex"
)

func main() {
	client, err := vertex.NewClient(context.TODO(), vertex.ClientConfig{Region: "global", ProjectID: "MY_PROJECT_ID"})
	if err != nil {
		panic(err.Error())
	}
	betaMessage, err := client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.BetaMessageParam{{
			OfUser: &anthropic.BetaUserMessageParam{
				Content: []anthropic.BetaContentBlockParamUnion{{
					OfText: &anthropic.BetaTextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaMessage.ID)
}
```
